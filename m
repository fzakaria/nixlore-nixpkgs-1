From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sou: init at 0.2.0
Date: Mon, 07 Apr 2025 14:44:50 +0000
Message-ID: <395190.c2783594522@nixpkgs.nixlore.dev>
In-Reply-To: <395190@nixpkgs.nixlore.dev>
References: <395190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395190#issuecomment-2783594522
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/v9ywq6y97yi4ppf3iml76ynyrd5rl62j-sou-0.2.0.drv' failed with exit code 1;
       last 25 log lines:
       >      panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
       >
```
Ah the checks fail on Darwin, probably due to the sandbox blocking local networking. There's a [barely documented flag](https://github.com/NixOS/nix/pull/11488)  to enable this, that might fix the test.
```
__darwinAllowLocalNetworking = true;
```
