From: "hubwoop" <hubwoop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sabnzbd: Can only ever run as user called "sabnzbd"
Date: Thu, 08 Aug 2024 06:34:23 +0000
Message-ID: <276994.c2275055889@nixpkgs.nixlore.dev>
In-Reply-To: <276994@nixpkgs.nixlore.dev>
References: <276994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276994#issuecomment-2275055889
X-GitHub-Login: hubwoop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can fix this by adding `homeMode = "770"` in the config for the sabnzbd user in the module:
> 
> ```nix
> users.users.sabnzbd = {
>     uid = config.ids.uids.sabnzbd;
>     group = "sabnzbd";
>     description = "sabnzbd user";
>     home = "/var/lib/sabnzbd/"; 
>     homeMode = "770"; # Here's the fix!
>     createHome = true;
> };
> ```
> 
> `770` would give full directory privileges to the sabnzbd user, along with anyone that you add to the sabnzbd group.
> 
> EDIT: Oh my god, I have had to edit this post like 10 times.

Here is an edit for your edit @Nanotwerp, which contains a missing semicolon ;)
