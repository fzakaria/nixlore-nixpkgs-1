From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] [staging] perl: 5.38.2 -> 5.40.0
Date: Tue, 10 Sep 2024 23:26:36 +0000
Message-ID: <333286.rc1752930139@nixpkgs.nixlore.dev>
In-Reply-To: <333286.patch.384f9f83363b@nixpkgs.nixlore.dev>
References: <333286@nixpkgs.nixlore.dev> <333286.patch.384f9f83363b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333286#discussion_r1752930139
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/cross540.patch b/pkgs/development/interpreters/perl/cross540.patch
> @@ -0,0 +1,224 @@
> [...]
> + #pod =method new
> +@@ -168,7 +168,12 @@ sub types_in {
> + sub with_merged_prereqs {
> +   my ($self, $other) = @_;
> +
> +-  my @other = blessed($other) ? $other : @$other;
> ++  eval 'require Scalar::Util';
> ++  my @other = unless($@){

@marcusramberg Hm, just came across this part - which seems broken? It's also in the original `cross.patch` tho..
