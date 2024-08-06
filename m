From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add hmac-sha2-512 to default Macs for OpenSSH
Date: Tue, 06 Aug 2024 05:39:36 +0000
Message-ID: <330874.rc1704936655@nixpkgs.nixlore.dev>
In-Reply-To: <330874.patch.b64eb21a86e1@nixpkgs.nixlore.dev>
References: <330874@nixpkgs.nixlore.dev> <330874.patch.b64eb21a86e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330874#discussion_r1704936655
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -438,6 +438,7 @@ in
>                  "hmac-sha2-512-etm@openssh.com"
>                  "hmac-sha2-256-etm@openssh.com"
>                  "umac-128-etm@openssh.com"
> +                "hmac-sha2-512"

Thank you for the PR and the detailed description, I have just one comment: Would it make sense to use the same entries as Mozilla proposes?

```suggestion
                "hmac-sha2-512"
                "hmac-sha2-256"
                "umac-128@openssh.com"
```

I also read the blog article mentioned in the description of this option and they recommend the same set of entries. That would align the default value more closely with what the documentation says.
