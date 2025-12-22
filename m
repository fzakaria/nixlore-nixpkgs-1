From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Mon, 22 Dec 2025 21:58:19 +0000
Message-ID: <422308.c3684310688@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#issuecomment-3684310688
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think dev part makes it work:
```
mkdir -p $dev/include
${lib.getExe rsync} -r --filter="+ */" \
  --filter="+ *.h" \
  --filter="- *" \
  --prune-empty-dirs \
  . $dev/include/
```

Maybe mkdir and cp should in the same condition
```
 mkdir -p $out/lib/php/extensions
          ''
          + lib.optionalString includeInPHPIniFile ''
            cp modules/${extName}.so $out/lib/php/extensions/${extName}.so
          ''
```
