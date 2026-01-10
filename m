From: "majenkotech" <majenkotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: FurMark
Date: Sat, 10 Jan 2026 15:29:42 +0000
Message-ID: <301760.c3733036832@nixpkgs.nixlore.dev>
In-Reply-To: <301760@nixpkgs.nixlore.dev>
References: <301760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301760#issuecomment-3733036832
X-GitHub-Login: majenkotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this on mine. Traced it down to file permissions. Arch installs it all in /opt/furmark with root permissions. It also symlinks log files to /var/log/furmark with root permissions. Simple fix: delete the two log file symlinks and give yourself write permission to /opt/furmark - it all runs fine then.
