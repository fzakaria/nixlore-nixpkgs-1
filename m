From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: default kTLS to on, disable sendfile when http2 is used to avoid performance regressions
Date: Tue, 11 Jun 2024 19:44:29 +0000
Message-ID: <309392.c2161488694@nixpkgs.nixlore.dev>
In-Reply-To: <309392@nixpkgs.nixlore.dev>
References: <309392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309392#issuecomment-2161488694
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius do you mean how to verify in general or the benefits?

Testing in general (if i understand everything correctly):
To be sure that kTLS was picked up one could check debug logs for nginx. Sadly we dont have debug enabled by default, so we need to override that with `.override { withDebug = true; }`. 
We can then set `services.nginx.logError = "stderr debug";` so that logs for debug logging show up in journalctl.

https://docs.nginx.com/nginx/admin-guide/monitoring/debugging/#writing-the-debugging-log-to-a-file

Also we need a vhost that has  `kTLS = true;` set and a kernel with TLS enabled/module, which is the default case for nixos https://github.com/NixOS/nixpkgs/blob/0b3a8c0684d7011338a93e575f3485e85c246397/pkgs/os-specific/linux/kernel/common-config.nix#L336 
Then the following logs should show up.


```log
Jun 11 21:36:29 tank nginx[11169]: 2024/06/11 21:36:29 [debug] 11169#11169: *1 BIO_get_ktls_send(): 1
```
https://github.com/nginx/nginx/blob/e734df6664e70f118ca3140bcef6d4f1750fa8fa/src/event/ngx_event_openssl.c#L1856

https://www.openssl.org/docs/man3.0/man3/BIO_get_ktls_send.html

We configure nginx to use sendfile when recommendedOptmisation is enabled
https://github.com/NixOS/nixpkgs/blob/c7b821ba2e1e635ba5a76d299af62821cbcb09f3/nixos/modules/services/web-servers/nginx/default.nix#L177



for performance things possibly that could help 
https://www.f5.com/company/blog/nginx/improving-nginx-performance-with-kernel-tls
i did not do any performance analysis by myself, but the article claims somewhat about ~13% ob ubuntu 21.10 in throughput when `sendfile` is used.


I hope that answers the question and helps.
