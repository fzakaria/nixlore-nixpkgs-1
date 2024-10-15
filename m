From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt4all: 3.3.0 -> 3.4.2
Date: Tue, 15 Oct 2024 20:09:24 +0000
Message-ID: <346185.c2414910348@nixpkgs.nixlore.dev>
In-Reply-To: <346185@nixpkgs.nixlore.dev>
References: <346185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346185#issuecomment-2414910348
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build currently broken due to qt6 changes. I believe it's caused by: #347268

```sh
/build/source/gpt4all-chat/src/server.cpp:460:20: error: no member named 'listen' in 'QHttpServer'
  460 |     if (!m_server->listen(QHostAddress::LocalHost, MySettings::globalInstance()->networkPort())) {
      |          ~~~~~~~~~~^
/build/source/gpt4all-chat/src/server.cpp:603:15: error: no member named 'afterRequest' in 'QHttpServer'
  603 |     m_server->afterRequest([] (QHttpServerResponse &&resp) {
      |     ~~~~~~~~~~^
/build/source/gpt4all-chat/src/server.cpp:604:14: error: no member named 'addHeader' in 'QHttpServerResponse'
  604 |         resp.addHeader("Access-Control-Allow-Origin", "*");
      |         ~~~~ ^
```
