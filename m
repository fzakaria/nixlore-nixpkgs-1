From: "sdellysse" <sdellysse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Filebrowser service
Date: Wed, 15 May 2024 18:23:03 +0000
Message-ID: <306615.c2113171183@nixpkgs.nixlore.dev>
In-Reply-To: <306615@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615#issuecomment-2113171183
X-GitHub-Login: sdellysse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After the above changes i can access the the webpage, but not login. Presumably the non-standard install doesn't add the bootstrap admin account. No Problem, i can just confirm this with the `users ls` command
> 
> ```
> $ sudo filebrowser-service-tool.sh users ls
> 2024/05/11 23:12:29 timeout
> ```
> 
> :-(
> 
> Edit: I needed to run `sudo systemctl stop filebrowser.service` to perform the action, which confirmed that no users where created. After creating a admin user, everything seems to work correctly.

This was a great catch, and I updated the `filebrowser-service-tool` to be a bit more aware of the peculiarities of how filebrowser works. I also added a note to the `services.filebrowser.enable` documentation stating that no users will be created by default, and how to do so.
