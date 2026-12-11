From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Fri, 11 Dec 2026 18:52:20 +0000
Message-ID: <584100.rc4892369374@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.1c80d1c13655@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.1c80d1c13655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4892369374
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix

```suggestion
  passthru.updateScript = nix-update-script {
      extraArgs = [
      "--version-regex"
      "client-[0-9.]+"
    ];
  };
```

Look at `src.tag` and see if it has a prefix such as `client-`, `server-`, `web-`, or `common-`. These are all coming from the same repo (a "monorepo") and you should configure `nix-update-script` with `--version-regex`.

(In other words, apply this change to the client, server, web, and common packages.)
