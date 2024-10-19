From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases.nix: throw aliases before 2022
Date: Sat, 19 Oct 2024 04:17:01 +0000
Message-ID: <349431.r2379212037@nixpkgs.nixlore.dev>
In-Reply-To: <349431@nixpkgs.nixlore.dev>
References: <349431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349431#pullrequestreview-2379212037
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

verified the diff with
```shell
diff \
  <(cat 349431.patch | grep -E '^-  ' | cut -c2- | sd '  (.*) = (.*); #.*' '  $1 = throw "'"'"'$1'"'"' has been renamed to/replaced by '"'"'$2'"'"'"; # Converted to throw 2024-10-17' ) \
  <(cat 349431.patch | grep -E '^\+  ' | cut -c2- )
```

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
