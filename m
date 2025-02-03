From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Mon, 03 Feb 2025 12:38:30 +0000
Message-ID: <359496.rc1939310583@nixpkgs.nixlore.dev>
In-Reply-To: <359496.patch.bff45e560bcd@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.patch.bff45e560bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1939310583
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notonoto-hs/package.nix b/pkgs/by-name/no/notonoto-hs/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "yuru7";
> +    repo = "NOTONOTO";
> +    tag = "v${version}";
> +    hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
> +  };
> +
> +  buildInputs = [

Should be nativeBuildInputs as theye are run on the buildPlatform and not the hostPlatform

```suggestion
  nativeBuildInputs = [
```
