From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 18 Apr 2024 13:53:23 +0000
Message-ID: <304943.c2063923237@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2063923237
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   File "/nix/store/v30fyz12420nz4ll1jj153dvjma6g9lg-rimsort-0-unstable-2024-04-15/lib/python3.11/site-packages/app/views/main_content_panel.py", line 2099, in _do_steamworks_api_call_animated
>     publishedfileids = check_if_pfids_blacklisted(
>                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/v30fyz12420nz4ll1jj153dvjma6g9lg-rimsort-0-unstable-2024-04-15/lib/python3.11/site-packages/app/utils/metadata.py", line 2183, in check_if_pfids_blacklisted
>     if steamdb.get(publishedfileid, {}).get("blacklist"):
>        ^^^^^^^^^^^
> AttributeError: 'NoneType' object has no attribute 'get'
> ```
> 
> Trying to run and download a workshop mod from steam through the app causes this (using the Steam app and not SteamCMD) Clicking Setting up SteamCMD causes a different error:
> 
> ```
> Traceback (most recent call last):
>   File "/nix/store/v30fyz12420nz4ll1jj153dvjma6g9lg-rimsort-0-unstable-2024-04-15/lib/python3.11/site-packages/app/views/main_content_panel.py", line 623, in actions_slot
>     self._do_setup_steamcmd()
>   File "/nix/store/v30fyz12420nz4ll1jj153dvjma6g9lg-rimsort-0-unstable-2024-04-15/lib/python3.11/site-packages/app/views/main_content_panel.py", line 1912, in _do_setup_steamcmd
>     self.steamcmd_wrapper.setup_steamcmd(
>   File "/nix/store/v30fyz12420nz4ll1jj153dvjma6g9lg-rimsort-0-unstable-2024-04-15/lib/python3.11/site-packages/app/utils/steam/steamcmd/wrapper.py", line 212, in setup_steamcmd
>     os.symlink(
> FileNotFoundError: [Errno 2] No such file or directory: '' -> '/home/binary/.local/share/RimSort/steam/steamapps/workshop/content/294100'
> ```

Hi @nyabinary , RimSort dev here

Could you please file an Issue on the RimSort repo and I will look into fixing this evening?
