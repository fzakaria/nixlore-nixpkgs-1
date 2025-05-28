From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Wed, 28 May 2025 23:45:24 +0000
Message-ID: <411870.rc2112933288@nixpkgs.nixlore.dev>
In-Reply-To: <411870.patch.e7afe8614943@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev> <411870.patch.e7afe8614943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#discussion_r2112933288
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
> @@ -1,133 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "apache";
> +    repo = "pulsar-client-python";
> +    tag = "v${version}";
> +    hash = "sha256-M8Y72VgtPdM80AO9jRyyyOFW6wQ7dbKH33alLWcTLV8=";
> +  };
> +
> +  build-system = [

```suggestion
  nativeBuildInputs = [
```
