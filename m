From: "valodzka" <valodzka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lolcat: `Source locally installed gems is ignoring because it is missing extensions`
Date: Wed, 04 Jun 2025 19:05:12 +0000
Message-ID: <400243.c2941126635@nixpkgs.nixlore.dev>
In-Reply-To: <400243@nixpkgs.nixlore.dev>
References: <400243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400243#issuecomment-2941126635
X-GitHub-Login: valodzka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For global workaround - install this overlay:

```
final: prev: {
  bundler = prev.bundler.overrideAttrs ({ postFixup ? "", ... }: {
    postFixup = postFixup + ''
      stubSpec=$(find $out -path '*bundler/stub_specification.rb')
      substituteInPlace $stubSpec \
        --replace-fail 'warn "Source #{source} is ignoring #{self} because it is missing extensions"' '# redacted because of https://github.com/NixOS/nixpkgs/issues/40024'
    '';
  });
}
```
