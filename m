From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Wed, 31 Jan 2024 13:27:08 +0000
Message-ID: <265959.c1919102422@nixpkgs.nixlore.dev>
In-Reply-To: <265959@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#issuecomment-1919102422
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When, in the shell opened by `nix run nixpkgs#nixpkgs-review -- pr 265959`, I run `refine`, I see the following output:
```
Using /nix/store/pagl4nq84q4r2wx0zfz52p1hdag9kfnk-openrefine-3.7.6/etc/refine.ini for configuration
-------------------------------------------------------------------------------------------------
You have 31545M of free memory.
Your current configuration is set to use 1400M of memory.
OpenRefine can run better when given more memory. Read our FAQ on how to allocate more memory here:
https://openrefine.org/docs/manual/installing#increasing-memory-allocation
-------------------------------------------------------------------------------------------------

14:21:34.629 [            refine_server] Starting Server bound to '127.0.0.1:3333' (0ms)
14:21:34.631 [            refine_server] refine.memory size: 1400M JVM Max heap: 1468006400 (2ms)
14:21:34.646 [            refine_server] Initializing context: '/' from '/nix/store/pagl4nq84q4r2wx0zfz52p1hdag9kfnk-openrefine-3.7.6/lib/webapp' (15ms)
14:21:34.805 [                   refine] Running in headless mode (159ms)
```
When I then access http://127.0.0.1:3333/ in my browser, I only see the OpenRefine logo (see screenshot below), but nothing else, and in the terminal output of `refine`, the following is added:
```
14:22:53.660 [                   refine] Starting OpenRefine 3.7.6 [none]... (78855ms)
14:22:53.660 [                   refine] initializing FileProjectManager with dir (0ms)
14:22:53.660 [                   refine] /home/das-g/.local/share/openrefine (0ms)
```
![screenshot of 127.0.0.1:3333 with only the OpenRefine logo visible, rest of the page is blank](https://github.com/NixOS/nixpkgs/assets/97746/3856528c-ba40-4804-9305-7dedeb5345b6)

Am I doing something wrong or is the package in this PR not yet fully working?
