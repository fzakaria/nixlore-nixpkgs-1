From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Tue, 03 Sep 2024 11:37:21 +0000
Message-ID: <339228.rc1741904189@nixpkgs.nixlore.dev>
In-Reply-To: <339228.patch.de1fdc9fe0ed@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev> <339228.patch.de1fdc9fe0ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#discussion_r1741904189
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -122,6 +122,41 @@ let
> [...]
> +      mkdir -p src/my_editable
> +
> +      cat > src/my_editable/main.py << EOF
> +      def main():
> +        print("hello mutable")
> +      EOF
> +
> +      test "$(my-script)" == "hello mutable"

If we prepend as suggested above, it might be a good idea to check that the editable is at the beginning of `sys.path` here
