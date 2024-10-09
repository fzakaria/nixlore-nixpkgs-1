From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: Allow importing repositories at startup
Date: Wed, 09 Oct 2024 23:41:56 +0000
Message-ID: <347302.c2403626339@nixpkgs.nixlore.dev>
In-Reply-To: <347302@nixpkgs.nixlore.dev>
References: <347302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347302#issuecomment-2403626339
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > that would still be subject to the timeout limits
> 
> The timeout is coming from systemd. If the import stuff is separated into it's own script, say `redmine-import-repos`, that the user needs to run from the shell, then there are no timeouts. Then users also can decide if they want a systemd service for that on their own.

I will play around with that in the next days and see if I can run it while Redmine is running. So one could use a systemd timer or cronjob which pulls latest changes into the repos and starts another import. Otherwise, Redmine pulls latest changes by opening the "Repository" tab and in my tests, when I had to do a full import, that killed the Redmine instance. So having a script that allows an automatic background import would be cool.
