From: "bioball" <bioball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Fri, 14 Feb 2025 00:55:28 +0000
Message-ID: <286658.rc1955407882@nixpkgs.nixlore.dev>
In-Reply-To: <286658.patch.077024241bf9@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev> <286658.patch.077024241bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#discussion_r1955407882
X-GitHub-Login: bioball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/set_commit_id.patch b/pkgs/by-name/pk/pkl/set_commit_id.patch
> @@ -0,0 +1,20 @@
> [...]
> +-        .command("git", "rev-parse", "--short", "HEAD")
> +-        .directory(project.rootDir)
> +-        .start()
> +-      process.waitFor().also { exitCode ->
> +-        if (exitCode == -1) throw RuntimeException(process.errorStream.reader().readText())
> +-      }
> +-      process.inputStream.reader().readText().trim()
> ++      "@commit_id@"

You can get rid of this and replace it with `-DcommitId=<commitId>` once https://github.com/apple/pkl/pull/954 is merged, and when building Pkl 0.28.
