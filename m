From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbox-services: init at 0.6.0
Date: Mon, 02 Dec 2024 06:19:33 +0000
Message-ID: <335821.rc1865284354@nixpkgs.nixlore.dev>
In-Reply-To: <335821.patch.ba60b1c1948a@nixpkgs.nixlore.dev>
References: <335821@nixpkgs.nixlore.dev> <335821.patch.ba60b1c1948a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335821#discussion_r1865284354
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bbox-services/package.nix b/pkgs/by-name/bb/bbox-services/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bbox-services";
> +    repo = "bbox";
> +    rev = "v${version}";
> +    hash = "sha256-NI6EL9UPqv1OtvEySGpk1jfHOykOvkTELkH+qR3dL3w=";
> +  };
> +
> +  cargoHash = "sha256-ofby7fHgybRE4inx0n28glwqHcddKTo+hKN/JkmR22I=";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-azZ67e+6JwaGuxBwvdq1l9GtenFuMqIHOOpqnoRv+II=";
```
The nix PR is 100% unrelated. I think it is actually a bug in the default fetcher, so we can just use the new one.
