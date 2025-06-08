From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: granian asginl dumped core while starting paperless
Date: Sun, 08 Jun 2025 09:31:23 +0000
Message-ID: <414214.c2953811895@nixpkgs.nixlore.dev>
In-Reply-To: <414214@nixpkgs.nixlore.dev>
References: <414214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414214#issuecomment-2953811895
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since paperless switched to granian I've heard of several people having issues with it, myself included. Workers locking up completely, cordumps etc. making the web interface inaccessible until the service is restarted. There seem to be several issues at play here..

The only upstream issues I could find are:

- https://github.com/paperless-ngx/paperless-ngx/discussions/9920
- https://github.com/emmett-framework/granian/discussions/554

Unfortunately these lock-ups take between 1-3 days to occur, so this is kind of hard to debug. I have bisected the problem in nixpkgs to when granian was introduced, so since several users seem to have problems with paperless recently, I would recommend switching back to gunicorn if possible. What do you think @K900 @SuperSandro2000 ?
