From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 04 Feb 2026 16:53:30 +0000
Message-ID: <404187.c3848579978@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#issuecomment-3848579978
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still an issue with the tests in the latest commits:
- `without-auth`: the server does not listen on the right port (after a restart with the same error as my last comment)
  ```
  machine # [   22.757937] tachidesk-server[1047]: 16:49:28.130 [main] INFO suwayomi.tachidesk.server.JavalinSetup -- Serving web static files for WEBUI
  machine # [   26.932620] tachidesk-server[1047]: 16:49:32.305 [main] INFO io.javalin.Javalin -- Starting Javalin ...
  machine # [   27.033748] tachidesk-server[1047]: 16:49:32.407 [main] INFO io.javalin.Javalin --
  machine # [   27.034485] tachidesk-server[1047]:        __                  ___           _____
  machine # [   27.035021] tachidesk-server[1047]:       / /___ __   ______ _/ (_)___      / ___/
  machine # [   27.035736] tachidesk-server[1047]:  __  / / __ `/ | / / __ `/ / / __ \    / __ \
  machine # [   27.036300] tachidesk-server[1047]: / /_/ / /_/ /| |/ / /_/ / / / / / /   / /_/ /
  machine # [   27.036856] tachidesk-server[1047]: \____/\__,_/ |___/\__,_/_/_/_/ /_/    \____/
  machine # [   27.037408] tachidesk-server[1047]:        https://javalin.io/documentation
  machine # [   27.039698] tachidesk-server[1047]: 16:49:32.413 [main] INFO io.javalin.Javalin -- Javalin started in 250ms \o/
  machine # [   27.066028] tachidesk-server[1047]: 16:49:32.439 [main] INFO io.javalin.Javalin -- Static file handler added: StaticFileConfig(hostedPath=/, directory=/var/lib/suwayomi-server/webUI, location=EXTERNAL, precompress=false, aliasCheck=null, headers={Cache-Control=max-age=0}, mimeTypes={}, roles=[]). File system location: '/var/lib/suwayomi-server/webUI'
  machine # [   27.082105] tachidesk-server[1047]: 16:49:32.453 [main] INFO io.javalin.Javalin -- Listening on http://0.0.0.0:4567/
  machine # [   27.100992] tachidesk-server[1047]: 16:49:32.473 [main] INFO io.javalin.Javalin -- You are running Javalin 6.7.0 (released June 22, 2025. Your Javalin version is 227 days old. Consider checking for a newer version.).
  ```
- `with-auth`: the server does listen on the right port (even after a restart) but the auth crash:
  ```
  machine # [   25.109655] tachidesk-server[1069]: 16:51:32.363 [main] INFO suwayomi.tachidesk.server.JavalinSetup --   Serving web static files for WEBUI
  machine # [   29.192539] tachidesk-server[1069]: 16:51:36.467 [main] INFO io.javalin.Javalin -- Starting Javalin ...
  machine # Connection to localhost (::1) 1234 port [tcp/search-agent] succeeded!
  machine: (finished: waiting for TCP port 1234 on localhost, in 16.63 seconds)
  machine: must succeed: curl --fail -u alice:pass http://localhost:1234/
  machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
  machine #                                  Dload  Upload   Total   Spent    Left  Speed
  machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0[   29.369653] tachidesk-server[1069]: 16:51:36.646 [main] INFO io.javalin.Javalin --
  machine # [   29.370635] tachidesk-server[1069]:        __                  ___           _____
  machine # [   29.371911] tachidesk-server[1069]:       / /___ __   ______ _/ (_)___      / ___/
  machine # [   29.372529] tachidesk-server[1069]:  __  / / __ `/ | / / __ `/ / / __ \    / __ \
  machine # [   29.373069] tachidesk-server[1069]: / /_/ / /_/ /| |/ / /_/ / / / / / /   / /_/ /
  machine # [   29.373652] tachidesk-server[1069]: \____/\__,_/ |___/\__,_/_/_/_/ /_/    \____/
  machine # [   29.374191] tachidesk-server[1069]:        https://javalin.io/documentation
  machine # [   29.375728] tachidesk-server[1069]: 16:51:36.652 [main] INFO io.javalin.Javalin -- Javalin started in 325ms \o/
  machine # [   29.426417] tachidesk-server[1069]: 16:51:36.703 [main] INFO io.javalin.Javalin -- Static file handler added: StaticFileConfig(hostedPath=/, directory=/var/lib/suwayomi-server/webUI, location=EXTERNAL, precompress=false, aliasCheck=null, headers={Cache-Control=max-age=0}, mimeTypes={}, roles=[]). File system location: '/var/lib/suwayomi-server/webUI'
  machine # [   29.452335] tachidesk-server[1069]: 16:51:36.728 [main] INFO io.javalin.Javalin -- Listening on http://0.0.0.0:1234/
  machine # [   29.486744] tachidesk-server[1069]: 16:51:36.763 [main] INFO io.javalin.Javalin -- You are running Javalin 6.7.0 (released June 22, 2025. Your Javalin version is 227 days old. Consider checking for a newer version.).
  machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
  machine # curl: (22) The requested URL returned error: 401
  machine: output:
  !!! Traceback (most recent call last):
  !!!   File "<string>", line 3, in <module>
  !!!     machine.succeed("curl --fail -u alice:pass http://localhost:1234/")
  !!!
  !!! RequestedAssertionFailed: command `curl --fail -u alice:pass http://localhost:1234/` failed (exit code 22)
  ```
