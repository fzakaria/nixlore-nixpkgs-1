From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox on darwin pulls in pipewire, causes eval error
Date: Fri, 24 Jan 2025 21:42:27 +0000
Message-ID: <366581.c2613427445@nixpkgs.nixlore.dev>
In-Reply-To: <366581@nixpkgs.nixlore.dev>
References: <366581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366581#issuecomment-2613427445
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ghenricc You are right. It would be helpful, for the time being, to raise a legible error message directing to unwrapped flavor.

Eventually, we should make the wrapper support Darwin. I don't think the existing Linux wrapper can be reused as-is, for the simple fact that Darwin apps are bundled into .app directories and their binaries cannot be simply substituted with a script setting envvars. For example, variables would have to be injected through the package `plist`. I don't think it's as simple as adjusting some paths in the existing wrapper, sadly.

I will add this error message to my backlog, but it make take a while. If you are up to, feel free to send a PR for this. 🙏
