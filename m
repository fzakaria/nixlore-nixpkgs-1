From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Tue, 01 Apr 2025 21:01:54 +0000
Message-ID: <394620.rc2023672913@nixpkgs.nixlore.dev>
In-Reply-To: <394620.rc2022281622@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev> <394620.rc2022281622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#discussion_r2023672913
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/judy/fix-source-date.patch b/pkgs/by-name/ju/judy/fix-source-date.patch
> @@ -0,0 +1,13 @@
> [...]
> + // Emit file header; note, ctime() output already contains a newline:
> +
> + 	(void) time(&currtime);
> ++	char *source_date_epoch = getenv("SOURCE_DATE_EPOCH");
> ++	if (source_date_epoch) {
> ++			currtime = (time_t) strtol(source_date_epoch, NULL, 10);
> ++	}
> + 	(void) printf(".\\\" Auto-translated to nroff -man from %s by %s at %s",

I have completely removed the timestamps here
