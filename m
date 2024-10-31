From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-create-agent: init at 1.6.1
Date: Thu, 31 Oct 2024 09:43:19 +0000
Message-ID: <300694.rc1824161060@nixpkgs.nixlore.dev>
In-Reply-To: <300694.patch.cd25e6760c27@nixpkgs.nixlore.dev>
References: <300694@nixpkgs.nixlore.dev> <300694.patch.cd25e6760c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300694#discussion_r1824161060
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-create-agent/package.nix b/pkgs/by-name/ar/arduino-create-agent/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "arduino";
> +    repo = "arduino-create-agent";
> +    rev = "${version}";
> +    hash = "sha256-7qKBFm/4uriyNguhhb28uE8w4k9qV0uKwJNhQ3bBbk8=";
> +  };
> +
> +  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
```
