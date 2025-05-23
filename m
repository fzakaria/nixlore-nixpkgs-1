From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add configurable dataDir and user/group options
Date: Fri, 23 May 2025 22:44:54 +0000
Message-ID: <408902.c2905963383@nixpkgs.nixlore.dev>
In-Reply-To: <408902@nixpkgs.nixlore.dev>
References: <408902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2905963383
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's what I did to fix Prowlarr:
> 
>     * Rolled back to the unbroken configuration.
> 
>     * In Prowlarr, I created a backup and copied it to a directory _**outside**_ of /var/lib/prowlarr.
> 
>     * Went back to the newer generation.
> 
>     * Deleted /var/lib/prowlarr and /var/lib/private/prowlarr.
> 
>     * Restarted Prowlarr's service (had to do this, the previous step, and restart my computer a few times for some reason).
> 
>     * In Prowlarr, I restored from the backup.
> 
>     * Restarted Prowlarr's service again.
> 
> 
> I do think it was far too hasty for this to be merged without formal steps to migrate, but at least it wasn't too complicated to fix.

Yeah, ideally there was more time to figure out migrations. 

The simplest way, for anyone reading, is to delete the symlink at `/var/lib/prowlarr`, move the files in /var/lib/private/prowlarr to /var/lib/prowlarr, then recursively change their owner to 'prowlarr' (or whatever user/group you choose) with chown. No need to re-set it back up and no data lost.
