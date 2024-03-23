From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex-oidc: 2.38.0 -> 2.39.0
Date: Sat, 23 Mar 2024 01:29:12 +0000
Message-ID: <298222.c2016277593@nixpkgs.nixlore.dev>
In-Reply-To: <298222@nixpkgs.nixlore.dev>
References: <298222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298222#issuecomment-2016277593
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(finished: waiting for unit dex.service, in 14.01 seconds)
machine: waiting for success: curl -fs 'localhost:8080/dex/auth/mock?client_id=oidcclient&response_type=code&redirect_uri=https://example.com/callback&scope=openid'
(finished: waiting for success: curl -fs 'localhost:8080/dex/auth/mock?client_id=oidcclient&response_type=code&redirect_uri=https://example.com/callback&scope=openid', in 0.07 seconds)
(finished: subtest: Web server gets ready, in 14.08 seconds)
subtest: Login
machine: must succeed: curl -fs 'localhost:8080/dex/auth/mock?client_id=oidcclient&response_type=code&redirect_uri=https://example.com/callback&scope=openid' | sed -n 's/.*state=\(.*\)">.*/\1/p'
(finished: must succeed: curl -fs 'localhost:8080/dex/auth/mock?client_id=oidcclient&response_type=code&redirect_uri=https://example.com/callback&scope=openid' | sed -n 's/.*state=\(.*\)">.*/\1/p', in 0.04 seconds)
Got state sbuxrjy6rwtusnxmpj4gpqgzl
machine: must succeed: curl -fs 'localhost:8080/dex/auth/mock/login?back=&state=sbuxrjy6rwtusnxmpj4gpqgzl' -d 'login=admin&password=password'
machine # [   13.337965] dex[966]: time="2024-03-23T01:28:37Z" level=info msg="login successful: connector \"mock\", username=\"Kilgore Trout\", preferred_username=\"\", email=\"kilgore@kilgore.trout\", groups=[]"
(finished: must succeed: curl -fs 'localhost:8080/dex/auth/mock/login?back=&state=sbuxrjy6rwtusnxmpj4gpqgzl' -d 'login=admin&password=password', in 0.05 seconds)
machine: must succeed: curl -fs localhost:8080/dex/approval?req=sbuxrjy6rwtusnxmpj4gpqgzl | sed -n 's/.*code=\(.*\)&amp;.*/\1/p'
machine: output: 
Test "Login" failed with error: "command `curl -fs localhost:8080/dex/approval?req=sbuxrjy6rwtusnxmpj4gpqgzl | sed -n 's/.*code=\(.*\)&amp;.*/\1/p'` failed (exit code 22)"
```
