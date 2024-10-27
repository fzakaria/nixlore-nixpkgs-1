From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Sun, 27 Oct 2024 20:41:22 +0000
Message-ID: <316266.rc1818178725@nixpkgs.nixlore.dev>
In-Reply-To: <316266.rc1818016671@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.rc1818016671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1818178725
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/meteorology/supercell-wx/patches/skip-git-versioning.patch b/pkgs/applications/science/meteorology/supercell-wx/patches/skip-git-versioning.patch
> @@ -0,0 +1,22 @@
> [...]
> +-    
> +-    if not repo.is_dirty(submodules = False):
> +-        copyrightYear = datetime.datetime.fromtimestamp(repo.head.commit.committed_date).year
> +-    else:
> +-        commitString  = commitString + "+dirty"
> +-        copyrightYear = datetime.date.today().year
> ++    commitString = "@rev@"
> ++    copyrightYear = datetime.date.today().year

I could just hard-code it to the year of the revision being built.
