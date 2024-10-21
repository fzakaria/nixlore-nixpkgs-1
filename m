From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron_32: 32.1.2 -> 32.2.1, electron_33-bin: init at 33.0.0
Date: Mon, 21 Oct 2024 19:29:47 +0000
Message-ID: <350122.c2427547295@nixpkgs.nixlore.dev>
In-Reply-To: <350122@nixpkgs.nixlore.dev>
References: <350122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350122#issuecomment-2427547295
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of `electron-source.electron_33` fails with
```
FAILED: obj/electron/electron_lib/electron_api_web_frame.o
clang++ -MD -MF obj/electron/electron_lib/electron_api_web_frame.o.d ... -c ../../electron/shell/renderer/api/electron_api_web_frame.cc -o obj/electron/electron_lib/electron_api_web_frame.o
../../electron/shell/renderer/api/electron_api_web_frame.cc:535:26: error: no member named 'GetRoutingID' in 'content::RenderFrame'
  535 |     return render_frame->GetRoutingID();
      |            ~~~~~~~~~~~~  ^
../../electron/shell/renderer/api/electron_api_web_frame.cc:815:31: error: no member named 'FromRoutingID' in 'content::RenderFrame'
  815 |         content::RenderFrame::FromRoutingID(routing_id);
      |         ~~~~~~~~~~~~~~~~~~~~~~^
../../electron/shell/renderer/api/electron_api_web_frame.cc:900:26: error: no member named 'GetRoutingID' in 'content::RenderFrame'
  900 |     return render_frame->GetRoutingID();
      |            ~~~~~~~~~~~~  ^
3 errors generated.
```
I don't have time to investigate. Thus I removed that package from this PR.
