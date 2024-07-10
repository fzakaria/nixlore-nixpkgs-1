From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Wed, 10 Jul 2024 08:03:49 +0000
Message-ID: <324127.c2219823181@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2219823181
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We get this error in the Immich logs while indexing photos:
```
Jul 09 23:26:18 server2 server[1740]: [Nest] 1740  - 07/09/2024, 11:26:18 PM   ERROR [Microservices:JobService] Unable to run job handler (faceDetection/face-detection): Error: Machine learning request to "http://immich-machine-learning:3003" failed with ConnectTimeoutError: Connect Timeout Error
```
Setting 
```
services.immich.environment.IMMICH_MACHINE_LEARNING_URL = "http://localhost:3003";
```
fixes the issue. Maybe we should have a default like `IMMICH_MACHINE_LEARNING_URL = "${cfg.host}:3003";` or something.

Also would it be possible to rename the `environment` option to `settings`?
