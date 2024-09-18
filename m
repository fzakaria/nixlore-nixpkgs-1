From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.aw-watcher-vim: init at 2023-10-09
Date: Wed, 18 Sep 2024 09:09:57 +0000
Message-ID: <321472.rc1764684365@nixpkgs.nixlore.dev>
In-Reply-To: <321472.patch.85c591ae348a@nixpkgs.nixlore.dev>
References: <321472@nixpkgs.nixlore.dev> <321472.patch.85c591ae348a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321472#discussion_r1764684365
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/patches/aw-watcher-vim/program_paths.patch b/pkgs/applications/editors/vim/plugins/patches/aw-watcher-vim/program_paths.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/plugin/activitywatch.vim
> ++++ b/plugin/activitywatch.vim
> +@@ -29,7 +29,7 @@ let s:heartbeat_apiurl = printf('%s/heartbeat?pulsetime=30', s:bucket_apiurl)
> + let s:http_response_code = {}
> + 
> + function! HTTPPostJson(url, data)
> +-    let l:req = ['curl', '-s', a:url,
> ++    let l:req = ['@curl@', '-s', a:url,

I am still wondering whether we should go as far as patching those...
According to me, it is of the user's responsibility to provide `curl`.

Both solution could work for me but we definitely need to agree on a consistent rule.
