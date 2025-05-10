From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zammad: upstream backup/restore scripts not included
Date: Sat, 10 May 2025 20:40:28 +0000
Message-ID: <405490.c2869146195@nixpkgs.nixlore.dev>
In-Reply-To: <405490@nixpkgs.nixlore.dev>
References: <405490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405490#issuecomment-2869146195
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I noticed that elasticsearch does not seem to be included with the NixOS zammad module. Without elasticsearch, completing email addresses does not work (and many other features as well), so I’m surprised that elasticsearch isn’t included out of the box.

Anyway, I added elasticsearch to my configuration.nix:

```nix
  services.elasticsearch = {
    enable = true;
    plugins = [
      pkgs.elasticsearchPlugins.ingest-attachment
    ];
  };
```

…verified the elasticsearch URL:

```
% cd /var/lib/zammad
% RAILS_ENV=production sudo -u zammad --preserve-env=RAILS_ENV ./bin/rails r "puts Setting.get('es_url')"
/nix/store/20959rvl1hp9xpg87p6h2v4l4xr340jj-ruby3.3-activesupport-7.0.8.1/lib/ruby/gems/3.3.0/gems/activesupport-7.0.8.1/lib/active_support/notifications/fanout.rb:3: warning: /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/mutex_m.rb was loaded from the standard library, but will no longer be part of the default gems starting from Ruby 3.4.0.
You can add mutex_m to your Gemfile or gemspec to silence this warning.
/nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69: warning: /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/drb.rb was loaded from the standard library, but will no longer be part of the default gems starting from Ruby 3.4.0.
You can add drb to your Gemfile or gemspec to silence this warning.
http://localhost:9200
```

…and rebuilt the index:

```
% cd /var/lib/zammad
% RAILS_ENV=production sudo -u zammad --preserve-env=RAILS_ENV ./bin/rake zammad:searchindex:rebuild[8]
```

The official Zammad Debian packages provide a `zammad` CLI wrapper, so that one doesn’t have to set RAILS_ENV and the working directory. Maybe that would be a nice enhancement for the NixOS zammad module, too?
