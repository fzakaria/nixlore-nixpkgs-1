From: "opsroller" <opsroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 21:41:39 +0000
Message-ID: <391407.c2741735038@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741735038
X-GitHub-Login: opsroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin Here's one example of why the `ulimit` is set to 1024 by default. 

https://unix.stackexchange.com/questions/37156/fork-bomb-on-a-mac


WARNING: DO NOT RUN THIS BLINDLY
```
:() { #Define a new shell function
  :|:& #Pipe function named ':' through itself, creating two copies of itself, and make them run in the background
} #End of function definition block
;: #Call the ':' function. Note how the function is defined with two calls to itself piped through each other. This starts a chain reaction: those two copies will in turn create two more, and so on, ad infinitum
```
