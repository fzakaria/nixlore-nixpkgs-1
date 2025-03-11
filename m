From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 5.0.6 -> 5.2.0
Date: Tue, 11 Mar 2025 17:28:54 +0000
Message-ID: <388592.c2715157131@nixpkgs.nixlore.dev>
In-Reply-To: <388592@nixpkgs.nixlore.dev>
References: <388592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388592#issuecomment-2715157131
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't affect us as long as we bundle it. If we don't, users should be able to directly download it from `alpaca`.
That being said, I'm having an error when trying to download it from `alpaca` (which I can repro on the flatpak version too):
```
HTTPConnectionPool(host='0.0.0.0', port=11434): Max retries exceeded with url: /api/tags (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7f602d1a1280>: Failed to establish a new connection: [Errno 111] Connection refused'))
```
This error aside, I think we should still keep `ollama` bundled. However, since `alpaca` supports other backends beyond just `ollama`, we might want to make it optional (still bundled by default) for those who may not want to use it for `ollama`.
