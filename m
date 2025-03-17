From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Can't declare devices in nixos config unless overrideDevice is false
Date: Mon, 17 Mar 2025 19:19:15 +0000
Message-ID: <326704.c2730590839@nixpkgs.nixlore.dev>
In-Reply-To: <326704@nixpkgs.nixlore.dev>
References: <326704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326704#issuecomment-2730590839
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, now that I have more understanding how it works, it seems to me that once the cfsr error is triggered, the error status of curl command is successful anyway, which leads to some curl calls just randomly not working.

The `curl --fail` flag is missing. And while at it, I'd add an outer loop over the whole thing. Hopefully eventually syncthing will write out the new api key. Gosh, this whole method of updating config is terribe, and rotating api keys out of the blue seems very automation-hostile. :D
