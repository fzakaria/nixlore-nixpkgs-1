From: "Panky-codes" <Panky-codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 08:07:38 +0000
Message-ID: <321521.rc1650538718@nixpkgs.nixlore.dev>
In-Reply-To: <321521.rc1650484253@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.rc1650484253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650538718
X-GitHub-Login: Panky-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "vmctl";
> +    rev = "5b6b7084b8cba06b474c0e020df965237f2c832c";
> +    sha256 = "sha256-yDgaY2RJXBjWkMSQb4JaJzMGLFzowfOGixSRzzv2iIk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    bash
> +    shellcheck

Something like this:
```
diff --git a/Makefile b/Makefile
index b06e6f4..184bd20 100644
--- a/Makefile
+++ b/Makefile
@@ -1,5 +1,11 @@
 SHELLCHECK := $(shell command -v shellcheck 2>/dev/null)
 
+default: all
+
+all:
+
+.PHONY: all check
+
 check:
 ifndef SHELLCHECK
        $(error "cannot find shellcheck; install to run check")
```
