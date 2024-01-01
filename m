From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Mon, 01 Jan 2024 21:51:18 +0000
Message-ID: <278142.rc1439089022@nixpkgs.nixlore.dev>
In-Reply-To: <278142@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#discussion_r1439089022
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqlelf/default.nix b/pkgs/development/tools/sqlelf/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-S2D918B/zuIpoF/FBTQKMjmPLjXt11wnxXMQ5rZrp7s=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  nativeBuildInputs = with python3Packages; [
```

This is what I meant. Same for `propagatedBuildInputs` and `nativeCheckInputs`.
