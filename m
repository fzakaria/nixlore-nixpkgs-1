From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix unreproducible build (manpage dates, fish completions)
Date: Sat, 05 Apr 2025 08:52:30 +0000
Message-ID: <396150.rc2029815804@nixpkgs.nixlore.dev>
In-Reply-To: <396150.rc2029809978@nixpkgs.nixlore.dev>
References: <396150@nixpkgs.nixlore.dev> <396150.rc2029809978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396150#discussion_r2029815804
X-GitHub-Login: 3pleX-dev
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

I chose to keep the date with SOURCE_DATE_EPOCH support rather than removing it to stay close to upstream's code, since I was planning to submit a PR there as well. I thought this approach would be more likely to be accepted by the kitty developers.
