From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] industrializer: unbreak on gcc 14, modernize
Date: Mon, 14 Apr 2025 06:33:03 +0000
Message-ID: <396082.rc2041496190@nixpkgs.nixlore.dev>
In-Reply-To: <396082.rc2041186638@nixpkgs.nixlore.dev>
References: <396082@nixpkgs.nixlore.dev> <396082.rc2041186638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396082#discussion_r2041496190
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/industrializer/package.nix b/pkgs/by-name/in/industrializer/package.nix
> @@ -42,6 +43,9 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "./autogen.sh";
>  
> +  # jack.c:190:5: error: initialization of 'const gchar * (*)(int)' {aka 'const char * (*)(int)'} from incompatible pointer type 'const char * (*)(int * (*)())

Yeah you're right, the mismatching types are both defined in the project itself.

I know that jack is in the build inputs, I was thinking about actually testing the program functionality.
