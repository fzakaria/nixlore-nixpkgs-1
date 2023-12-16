From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix offline detection is masking errors, breaking system.autoUpgrade
Date: Sat, 16 Dec 2023 07:07:28 +0000
Message-ID: <274146.c1858744780@nixpkgs.nixlore.dev>
In-Reply-To: <274146@nixpkgs.nixlore.dev>
References: <274146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274146#issuecomment-1858744780
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After pondering on this for a while, I'm becoming more convinced that the issue is nix itself:
* behaving as if `--offline` had been passed explicitly, based on some auto-detection of connectivity
* having this take precedence over `--refresh` that *was* passed explicitly
* ignoring "fatal" errors in updates and proceeding anyway

I have masked this with a service `preStart` that checks ssh connectivity to the git repo server, which will fail and allow systemd retries. But that should not be necessary and these errors should be returned.
