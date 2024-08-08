From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 1.22.0 -> 1.23.1
Date: Thu, 08 Aug 2024 18:02:44 +0000
Message-ID: <329898.c2276378796@nixpkgs.nixlore.dev>
In-Reply-To: <329898@nixpkgs.nixlore.dev>
References: <329898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329898#issuecomment-2276378796
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AlekSi For some reason now running `ferretdb` (even outside of systemd) create this error:
```
panic: not true

goroutine 1 [running]:
github.com/FerretDB/FerretDB/internal/util/must.BeTrue(...)
	github.com/FerretDB/FerretDB/internal/util/must/must.go:69
github.com/FerretDB/FerretDB/internal/util/logging.shortPath({0x1bc3eee?, 0x2172af8?})
	github.com/FerretDB/FerretDB/internal/util/logging/handler.go:50 +0xbe
github.com/FerretDB/FerretDB/internal/util/logging.(*consoleHandler).Handle(_, {_, _}, {{0xc1a55fd26d505344, 0x2fd2529, 0x221ab60}, {0xc000488000, 0x1c}, 0x0, 0x104250e, ...})
	github.com/FerretDB/FerretDB/internal/util/logging/console_handler.go:112 +0x3ff
github.com/FerretDB/FerretDB/internal/util/logging.(*Handler).Handle(_, {_, _}, {{0xc1a55fd26d505344, 0x2fd2529, 0x221ab60}, {0xc000488000, 0x1c}, 0x0, 0x104250e, ...})
	github.com/FerretDB/FerretDB/internal/util/logging/handler.go:143 +0xd5
log/slog.(*Logger).logAttrs(0xc000328240, {0x195ebb0, 0x227df80}, 0x0, {0xc000488000, 0x1c}, {0xc0004ac488, 0x8, 0xe})
	log/slog/logger.go:277 +0x1e4
log/slog.(*Logger).LogAttrs(...)
	log/slog/logger.go:195
main.run()
	github.com/FerretDB/FerretDB/cmd/ferretdb/main.go:393 +0x668
main.main()
	github.com/FerretDB/FerretDB/cmd/ferretdb/main.go:224 +0x75
```
