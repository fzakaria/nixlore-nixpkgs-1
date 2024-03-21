From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Thu, 21 Mar 2024 11:03:14 +0000
Message-ID: <297434.c2011948985@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2011948985
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meets a wired problem. Only parts config in `/etc/ly/config.ini`  takes effect. According to strace, the file is read successfully. However, some configured dirs are read but some aren't (the default one is used). There is no output in stderr as well.

Edit:
I think I find the reason. ly uses configator and configator parses a line with max length 80.
