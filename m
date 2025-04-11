From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Fri, 11 Apr 2025 11:24:13 +0000
Message-ID: <348290.r2760021022@nixpkgs.nixlore.dev>
In-Reply-To: <348290@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#pullrequestreview-2760021022
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [X] commits messages follow the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [X] module path fits the guidelines
- [x] module has the RFC-42 style `settings` option instead of an ad-hoc solution
- [X] unprivileged user is used to run the service
- [x] options have appropriate types
- [X] options have defaults
- [x] options have examples
- [X] options have descriptions
- [X] no unneeded package is added to `environment.systemPackages`
- [X] `meta.maintainers` is set
- [x] a [release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) entry for a module is present
- [ ] module documentation is declared in `meta.doc` (optional, but recommended)
- [X] examples from the module documentation are working
- [ ] module has a NixOS test (optional, but recommended)
- [ ] module NixOS tests succeed on ARCHITECTURE (if exists)


##### Comments

The service works as expected

```nix
{
  services.godns = {
    enable = true;
    # https://developers.cloudflare.com/fundamentals/api/get-started/create-token/
    loadCredential = [ "login_token:/run/secrets/login_token" ];
    settings = {
      provider = "Cloudflare";
      login_token_file = "$CREDENTIALS_DIRECTORY/login_token";
      # sets A record for test.mydomain.xyz with an external ip address 
      domains = [
        {
          domain_name = "mydomain.xyz";
          sub_domains = [ "test" ];
        }
      ];
      ip_urls = [ "https://ifconfig.co/" "https://api.ip.sb/ip" ];
      ip_type = "IPv4";
      interval = 300;
    };
  };
}
```

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
