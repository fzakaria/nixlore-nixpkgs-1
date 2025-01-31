From: "krostar" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: fix config validation to avoid check at build time
Date: Fri, 31 Jan 2025 16:25:18 +0000
Message-ID: <375886.c2627742395@nixpkgs.nixlore.dev>
In-Reply-To: <375886@nixpkgs.nixlore.dev>
References: <375886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375886#issuecomment-2627742395
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! I appreciate your time and insights.

I'm glad you share my concern that the original PR introduced an unwanted behavior by requiring the NATS configuration to be valid during derivation build time. This makes the NixOS module unusable in many scenarios.

Regarding configuration mutability, you're absolutely correct. The configuration file will point to the Nix store and won't be writable. From what I understand, this isn't new behavior and should be expected: even if I removed the [symbolic link created in the original PR](https://github.com/NixOS/nixpkgs/pull/322035/files#diff-fcedbf564c4f3633175f649a0ae5863cab3ddc907f239793713d371480bd8e7cR18), I don't think that file would have been writable either, as the symbolic link pointed to the nix store. I don't think this PR creates a regression on that topic, but maybe I'm missing something.

About the dependency ordering, I believe your suggestion of using systemd attributes like ConditionPathExists or Wants is a great solution. This ensures that the TLS keys are generated before NATS starts. I don't think it makes sense to try to deal with that complexity in this module, as I think leaving the synchronization mechanism to the module user is the most flexible approach, allowing them to integrate it based on their specific setup. For example, like this:
```nix
systemd.services.nats = {
    after = ["acme-finished-${domain}.target"];
    requires = ["acme-finished-${domain}.target"];
};
```

Let me know if you have any further comments or questions.
