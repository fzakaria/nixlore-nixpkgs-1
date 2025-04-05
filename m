From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix unreproducible build (manpage dates, fish completions)
Date: Sat, 05 Apr 2025 08:25:47 +0000
Message-ID: <396150.rc2029809978@nixpkgs.nixlore.dev>
In-Reply-To: <396150.patch.44a881fcf815@nixpkgs.nixlore.dev>
References: <396150@nixpkgs.nixlore.dev> <396150.patch.44a881fcf815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396150#discussion_r2029809978
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitty/fix-timestamp-reproducibility.patch b/pkgs/by-name/ki/kitty/fix-timestamp-reproducibility.patch
> @@ -0,0 +1,35 @@
> [...]
> + 
> + func (self *Command) GenerateManPages(level int, recurse bool) (err error) {
> +@@ -149,7 +159,7 @@
> + 		return err
> + 	}
> + 	defer outf.Close()
> +-	fmt.Fprintf(outf, `.TH "%s" "1" "%s" "%s" "%s"`, name, time.Now().Format("Jan 02, 2006"), kitty.VersionString, "kitten Manual")
> ++	fmt.Fprintf(outf, `.TH "%s" "1" "%s" "%s" "%s"`, name, getDeterministicTimestamp().Format("Jan 02, 2006"), kitty.VersionString, "kitten Manual")

Is a date mandatory here? It might be even neater to just leave it out?
