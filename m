From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildPerlPackage should automatically call patchShebangs
Date: Thu, 06 Mar 2025 09:27:52 +0000
Message-ID: <387545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387545
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's say we have this derivation
```nix
{ lib
, fetchurl
, pkgs
,
}:
# Generated via nix run nixpkgs#nix-generate-from-cpan
# See https://nixos.wiki/wiki/Perl
pkgs.perlPackages.buildPerlPackage {
  pname = "App-GitHubPullRequest";
  version = "0.6.0";
  src = pkgs.fetchurl {
    url = "mirror://cpan/authors/id/R/RO/ROBINS/App-GitHubPullRequest-0.6.0.tar.gz";
    sha256 = "c47ab674f5242b58429afb2e05487b0f547dce2de24c18dda4ee97d23e1228a1";
  };
  propagatedBuildInputs = [ pkgs.perlPackages.JSON ];
  meta = {
    homepage = "https://metacpan.org/module/App::GitHubPullRequest";
    description = "Command-line tool to query GitHub pull requests";
    license = with pkgs.lib.licenses; [ artistic1 gpl1Plus ];
  };
}
```

Once you build this, running resulting $out/bin/git-pr binary you would get this
```
Can't locate App/GitHubPullRequest.pm in @INC (you may need to install the App::GitHubPullRequest module) (@INC contains: /nix/store/i07kjh13x2qsgb3h9b73q3xx9dqsqy7c-perl5.40.0-App-GitHubPullRequest-0.6.0/bin/../lib /nix/store/i07kjh13x2qsgb3h9b73q3xx9dqsqy7c-perl5.40.0-App-GitHubPullRequest-0.6.0/lib/perl5/site_perl /nix/store/5a4rg15lgg8r31gcpzkcgm2c5wi8zzgd-perl5.40.0-JSON-4.10/lib/perl5/site_perl /nix/store/cwlch1mxd40ayx8qy7hl8q2scrwgqhg6-perl-5.40.0/lib/perl5/site_perl /Library/Perl/5.34/darwin-thread-multi-2level /Library/Perl/5.34 /Network/Library/Perl/5.34/darwin-thread-multi-2level /Network/Library/Perl/5.34 /Library/Perl/Updates/5.34.1 /System/Library/Perl/5.34/darwin-thread-multi-2level /System/Library/Perl/5.34 /System/Library/Perl/Extras/5.34/darwin-thread-multi-2level /System/Library/Perl/Extras/5.34) at /nix/store/i07kjh13x2qsgb3h9b73q3xx9dqsqy7c-perl5.40.0-App-GitHubPullRequest-0.6.0/bin/.git-pr-wrapped line 12.
BEGIN failed--compilation aborted at /nix/store/i07kjh13x2qsgb3h9b73q3xx9dqsqy7c-perl5.40.0-App-GitHubPullRequest-0.6.0/bin/.git-pr-wrapped line 12.
```

This is because shebang has `bin/env perl`, which uses default, system used Perl version. It can be fixed by adjusting derivation like so
```nix
postPatch = ''
    patchShebangs .
  '';
```


Why not do this automatically?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387545
