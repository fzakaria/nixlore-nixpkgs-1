From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_fprint_grosshack: init at 0.3.0
Date: Tue, 29 Apr 2025 00:30:49 +0000
Message-ID: <402506.rc2065132239@nixpkgs.nixlore.dev>
In-Reply-To: <402506.patch.96cf614ce296@nixpkgs.nixlore.dev>
References: <402506@nixpkgs.nixlore.dev> <402506.patch.96cf614ce296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402506#discussion_r2065132239
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_fprint_grosshack/package.nix b/pkgs/by-name/pa/pam_fprint_grosshack/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "pam_fprint_grosshack";
> +  version = "0.3.0";
> +  outputs = [ "out" ];
> +
> +  src = fetchurl {
> +    url = "https://gitlab.com/mishakmak/pam-fprint-grosshack/-/archive/v${version}/pam-fprint-grosshack-v0.3.0.tar.gz";
> +    sha256 = "sha256-5NiVV0o0dkc6SsWgKT09/zgMw8lZtWTlSUqV2qnYsV8=";
> +  };

why can't we use fetch from gitlab?
```suggestion
  src = fetchFromGitLab {
    owner = "mishakmak";
    repo = "pam-fprint-grosshack";
    tag = "v${version}";
    sha256 = "sha256-5NiVV0o0dkc6SsWgKT09/zgMw8lZtWTlSUqV2qnYsV8=";
  };
```
