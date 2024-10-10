From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Thu, 10 Oct 2024 12:36:50 +0000
Message-ID: <336261.rc1795342060@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.5695bf6cfe40@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.5695bf6cfe40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1795342060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/codeowners-validator/default.nix b/ci/codeowners-validator/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "f3651e3810802a37bd965e6a9a7210728179d076";
> +    hash = "sha256-5aSmmRTsOuPcVLWfDF6EBz+6+/Qpbj66udAmi1CLmWQ=";
> +  };
> +  patches = [
> +    # https://github.com/mszostok/codeowners-validator/pull/222
> +    (fetchpatch {
> +      name = "user-write-access-check";
> +      url = "https://github.com/mszostok/codeowners-validator/compare/f3651e3810802a37bd965e6a9a7210728179d076...840eeb88b4da92bda3e13c838f67f6540b9e8529.patch";

Isn't it kinda a bit up to luck if the commits get garbage collected in unmerged PRs? When you receive review feedback and force push things, the URL might break over time.
