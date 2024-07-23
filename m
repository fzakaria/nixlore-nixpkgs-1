From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Tue, 23 Jul 2024 09:06:17 +0000
Message-ID: <310474.c2244663832@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2244663832
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > @gador I just copy all services settings from todesk's service. But according to my testing, Service seems to run on other users but settings won't be saved.
> 
> I'm not familiar with `todesk`. But if settings don't persist, I suggest you look at the logs and find the location of the settings file (usually `/var/lib/ todesk` ) and check the permissions. I would suggest you remove that location and add something along those lines:
> 
> ```
> DynamicUser = true;
> User = "todesk";
> Group = "todesk";
> WorkingDirectory = stateDir;
> StateDirectory = "todesk";
> StateDirectoryMode = "0750";
> ```
> 
> which _should_ work and then re-deploy your service. Generally I'd like services to have the least amount of priveleges, when possible.

@gador  I have already tried these ways but It just doesn't work.

And it is seemed that it won't work even on ubuntu if we run service as normal user.
