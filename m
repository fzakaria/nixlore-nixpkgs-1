From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomanagedocker: init at 1.4
Date: Tue, 08 Oct 2024 17:43:47 +0000
Message-ID: <347300.rc1792274073@nixpkgs.nixlore.dev>
In-Reply-To: <347300.patch.454dd145513f@nixpkgs.nixlore.dev>
References: <347300@nixpkgs.nixlore.dev> <347300.patch.454dd145513f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347300#discussion_r1792274073
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomanagedocker/package.nix b/pkgs/by-name/go/gomanagedocker/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildGoModule rec {
> +  pname = "gomanagedocker";
> +  version = "1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "ajayd-san";
> +    repo = "gomanagedocker";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
This should fix the error above.
