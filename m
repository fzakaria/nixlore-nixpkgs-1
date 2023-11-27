From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkiwix: 12.1.1 -> 13.0.0
Date: Mon, 27 Nov 2023 01:58:20 +0000
Message-ID: <269953.c1827013262@nixpkgs.nixlore.dev>
In-Reply-To: <269953@nixpkgs.nixlore.dev>
References: <269953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269953#issuecomment-1827013262
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaks `kiwix-tools`:
```
../src/manager/kiwix-manage.cpp: In function 'int handle_add(kiwix::Library*, const std::string&, int, char**)':
../src/manager/kiwix-manage.cpp:166:33: error: no matching function for call to 'kiwix::Manager::Manager(kiwix::Library*&)'
  166 |   kiwix::Manager manager(library);
```

there's a new 3.6.0 release of kiwix-tools. hopefully updating these in tandem will resolve that. i'll try that, and either open a new PR or document the next steps here.
