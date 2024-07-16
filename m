From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.gitlab`: Allow using `services.gitlab.registry` without specifying certificate
Date: Tue, 16 Jul 2024 12:33:56 +0000
Message-ID: <327635.c2230776578@nixpkgs.nixlore.dev>
In-Reply-To: <327635@nixpkgs.nixlore.dev>
References: <327635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327635#issuecomment-2230776578
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an example of running a registry locally with HTTP, an excerpt from an omnibus config for the registry:

```ruby
registry_external_url 'https://registry.gitlab.cobalt.rocks'
gitlab_rails['registry_enabled'] = true
gitlab_rails['registry_host'] = "registry.gitlab.cobalt.rocks"
gitlab_rails['registry_port'] = 443
gitlab_rails['registry_api_url'] = "http://127.0.0.1:6050"
registry['registry_http_addr'] = "127.0.0.1:6050"
registry['debug_addr'] = "127.0.0.1:6037"
```

Edit: To clarify, this is what I would expect to be possible with the `services.gitlab` module. The configuration above is taken from the live setup used for `gitlab.cobalt.rocks` with a TLS-terminating NGINX.
