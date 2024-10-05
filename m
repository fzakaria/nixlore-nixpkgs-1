From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add lv2 path env var
Date: Sat, 05 Oct 2024 12:31:58 +0000
Message-ID: <346137.c2395042202@nixpkgs.nixlore.dev>
In-Reply-To: <346137@nixpkgs.nixlore.dev>
References: <346137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346137#issuecomment-2395042202
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > #238268 (ardour: fix default plugin search paths) is kinda similar.
> 
> Yeah, the patch in the PR modifies the search paths directly in the Ardour source code as they were hardcoded into there. Are you saying that one of the search paths is missing?
> 
> Does your change make plugins appear that were missing before?
> 
> Seems like a library called Lilv is used to scan for LV2 plugins in Ardour: https://github.com/Ardour/ardour/blob/33806a273504888d513b44ec596904fbfd59e50b/libs/ardour/lv2_plugin.cc#L3793
> 
> I think it makes sense to take your PR further. You could keep the patch, but it would also be possible to port some of the changes to simple ENV overrides.
> 
> For example LXVST_PATH is checked and some others too. You could see for which you could fix them by setting an ENV instead:
> 
> https://github.com/Ardour/ardour/blob/33806a273504888d513b44ec596904fbfd59e50b/libs/ardour/plugin_manager.cc#L299
> 
> If you would do this for all search paths that Ardour cares about, then the patch could be dropped. Most of the searching happens in https://github.com/Ardour/ardour/blob/master/libs/ardour/plugin_manager.cc except for LV2 plugins as I also just found out.

I have been looking at the code, and I guess the way to go would be to add a patch for lilv instead of going the environment variable way (which is specific to Ardour).

The place to adapt/patch is:
https://github.com/lv2/lilv/blob/master/src/lilv_config.h#L29

Then also all the other applications that depend on lilv will find the plugins on NixOs.

I will close this PR and reopen one with a patch for lilv.
