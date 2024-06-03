From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 17:38:24 +0000
Message-ID: <316647.rc1624830475@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1624752110@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1624752110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624830475
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +, maven
> +}:
> +
> +let
> +  mvn = maven.override { jdk = jdk11; };
> +
> +  pname = "protege";
> +  version = "5.6.4";

I agree, but I think I'll leave the Maven override inside of the let-bind. I feel like an in-line override at the head of a line would add too much noise and distract many reading eyes (mine included).
