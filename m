From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 27 Dec 2024 20:12:01 +0000
Message-ID: <360151.c2564001843@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2564001843
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to run the emulator in headless mode both on x86_64-linux and aarch64-darwin (when built as can be seen [here](https://github.com/rhinofi/android-nixpkgs-test/blob/ef031810d7d2bb837dd58e09f36dbb645ed38bab/flake.nix#L30-L46)), but I'm having some issues with dev shell created via [devenv's android module](https://github.com/cachix/devenv/blob/991abff153b995192bf36655394246fc97ba8627/src/modules/integrations/android.nix) which seems to include the x86 emulator on aarch64-darwin. Don't have the time to debug it further now, but can get back to it early next week

No worries. Thank you for checking it!

the cachix/devenv is new to me, so I couldn't find out how to set the `inputs.nixpkgs` to the HEAD commit of this PR! Also I found the [failed test](https://github.com/cachix/devenv/actions/runs/12462416205/job/34785238539#step:13:240) in that repository, where the main problem looks like this
```
[2024-12-23 07:44:59][Info][error:FailureResponse (Request {requestPath = (BaseUrl {baseUrlScheme = Https, baseUrlHost = "cachix.org", baseUrlPort = 443, baseUrlPath = ""},"/api/v1/cache/devenv/multipart-nar"), requestQueryString = fromList [("compression",Just "zst")], requestBody = Nothing, requestAccept = fromList [application/json;charset=utf-8,application/json], requestHeaders = fromList [("Authorization","<REDACTED>")], requestHttpVersion = HTTP/1.1, requestMethod = "POST"}) (Response {responseStatusCode = Status {statusCode = 502, statusMessage = "Bad Gateway"}, responseHeaders = fromList [("Server","cloudflare"),("Date","Mon, 23 Dec 2024 07:44:59 GMT"),("Content-Type","text/html"),("Content-Length","155"),("Connection","keep-alive"),("CF-RAY","8f66bac168f78d79-HEL")], responseHttpVersion = HTTP/1.1, responseBody = "<html>\r\n<head><title>502 Bad Gateway</title></head>\r\n<body>\r\n<center><h1>502 Bad Gateway</h1></center>\r\n<hr><center>cloudflare</center>\r\n</body>\r\n</html>\r\n"})] Failed /nix/store/3yk79xqb46lgzm8wdmwabdhcxcwxlb4j-devenv-test
```
Not sure what I am looking at, or even this is what you have referring to!
