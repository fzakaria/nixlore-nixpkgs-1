From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zammad: upstream backup/restore scripts not included
Date: Sat, 10 May 2025 18:48:21 +0000
Message-ID: <405490.c2869101006@nixpkgs.nixlore.dev>
In-Reply-To: <405490@nixpkgs.nixlore.dev>
References: <405490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405490#issuecomment-2869101006
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it would be easiest to temporarily set a password for the `zammad` postgres user, so I went ahead and tried it again with a password:
```
root@zammadn /var/lib/zammad/contrib/backup % echo '  password: zammad' >> ../../config/database.yml
root@zammadn /var/lib/zammad/contrib/backup % sed -i 's,host: /run/postgresql,host: 127.0.0.1,g' ../../config/database.yml
root@zammadn /var/lib/zammad/contrib/backup % ./zammad_restore.sh                                   
# Zammad restore started - Sa 10. Mai 20:28:14 CEST 2025!

The restore will delete your current database! 
Be sure to have a backup available! 

Please ensure to have twice the storage of the uncompressed backup size! 


Note that the restoration USUALLY requires root permissions as services are stopped! 


Enter 'yes' if you want to proceed!
Restore?: yes
Enter file date to restore: 
latest
File date: latest
Enter db date to restore: 
latest
DB date: latest
# Stopping Zammad
Failed to stop zammad.service: Unit zammad.service not loaded.


 # WARNING: You don't seem to have administrative permissions!
 #-> This may be fine if you're on a source code installation.
 #-> Please ensure that Zammad is NOT running - otherwise restore will FAIL.

# Restoring Files
# Ensuring correct file permissions ...
# Checking requirements
# ... Dropping current database zammad
(in /var/lib/zammad)
/nix/store/20959rvl1hp9xpg87p6h2v4l4xr340jj-ruby3.3-activesupport-7.0.8.1/lib/ruby/gems/3.3.0/gems/activesupport-7.0.8.1/lib/active_support/notifications/fanout.rb:3: warning: /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/mutex_m.rb was loaded from the standard library, but will no longer be part of the default gems starting from Ruby 3.4.0.
You can add mutex_m to your Gemfile or gemspec to silence this warning.
/nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69: warning: /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/drb.rb was loaded from the standard library, but will no longer be part of the default gems starting from Ruby 3.4.0.
You can add drb to your Gemfile or gemspec to silence this warning.
rake aborted!
ExecJS::RuntimeUnavailable: Could not find a JavaScript runtime. See https://github.com/rails/execjs for a list of available runtimes. (ExecJS::RuntimeUnavailable)
/nix/store/v89f0n91qqm2h330m9sz5rvcsn3d7phq-ruby3.3-execjs-2.9.1/lib/ruby/gems/3.3.0/gems/execjs-2.9.1/lib/execjs/runtimes.rb:68:in `autodetect'
/nix/store/v89f0n91qqm2h330m9sz5rvcsn3d7phq-ruby3.3-execjs-2.9.1/lib/ruby/gems/3.3.0/gems/execjs-2.9.1/lib/execjs.rb:5:in `<module:ExecJS>'
/nix/store/v89f0n91qqm2h330m9sz5rvcsn3d7phq-ruby3.3-execjs-2.9.1/lib/ruby/gems/3.3.0/gems/execjs-2.9.1/lib/execjs.rb:4:in `<main>'
/nix/store/wx8mf1fnlycz4ws3yimzvsljaqmg5lqh-ruby3.3-bootsnap-1.18.3/lib/ruby/gems/3.3.0/gems/bootsnap-1.18.3/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:30:in `require'
/nix/store/fram1kw4iqnwli2dm0v29smcx266x7fb-ruby3.3-zeitwerk-2.6.13/lib/ruby/gems/3.3.0/gems/zeitwerk-2.6.13/lib/zeitwerk/kernel.rb:34:in `require'
/var/lib/zammad/config/pre_initializers/load_asset_gems.rb:10:in `block in <main>'
/var/lib/zammad/config/pre_initializers/load_asset_gems.rb:9:in `each'
/var/lib/zammad/config/pre_initializers/load_asset_gems.rb:9:in `<main>'
/nix/store/wx8mf1fnlycz4ws3yimzvsljaqmg5lqh-ruby3.3-bootsnap-1.18.3/lib/ruby/gems/3.3.0/gems/bootsnap-1.18.3/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:30:in `require'
/nix/store/fram1kw4iqnwli2dm0v29smcx266x7fb-ruby3.3-zeitwerk-2.6.13/lib/ruby/gems/3.3.0/gems/zeitwerk-2.6.13/lib/zeitwerk/kernel.rb:34:in `require'
/var/lib/zammad/config/application.rb:17:in `block in <main>'
/var/lib/zammad/config/application.rb:16:in `each'
/var/lib/zammad/config/application.rb:16:in `<main>'
/var/lib/zammad/Rakefile:7:in `require_relative'
/var/lib/zammad/Rakefile:7:in `<main>'
(See full trace by running task with --trace)
# ... Creating database zammad for owner zammad
(in /var/lib/zammad)
/nix/store/20959rvl1hp9xpg87p6h2v4l4xr340jj-ruby3.3-activesupport-7.0.8.1/lib/ruby/gems/3.3.0/gems/activesupport-7.0.8.1/lib/active_support/notifications/fanout.rb:3: warning: /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/mutex_m.rb was loaded from the standard library, but will no longer be part of the default gems starting from Ruby 3.4.0.
You can add mutex_m to your Gemfile or gemspec to silence this warning.
/nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69: warning: /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/drb.rb was loaded from the standard library, but will no longer be part of the default gems starting from Ruby 3.4.0.
You can add drb to your Gemfile or gemspec to silence this warning.
rake aborted!
ExecJS::RuntimeUnavailable: Could not find a JavaScript runtime. See https://github.com/rails/execjs for a list of available runtimes. (ExecJS::RuntimeUnavailable)
/nix/store/v89f0n91qqm2h330m9sz5rvcsn3d7phq-ruby3.3-execjs-2.9.1/lib/ruby/gems/3.3.0/gems/execjs-2.9.1/lib/execjs/runtimes.rb:68:in `autodetect'
/nix/store/v89f0n91qqm2h330m9sz5rvcsn3d7phq-ruby3.3-execjs-2.9.1/lib/ruby/gems/3.3.0/gems/execjs-2.9.1/lib/execjs.rb:5:in `<module:ExecJS>'
/nix/store/v89f0n91qqm2h330m9sz5rvcsn3d7phq-ruby3.3-execjs-2.9.1/lib/ruby/gems/3.3.0/gems/execjs-2.9.1/lib/execjs.rb:4:in `<main>'
/nix/store/wx8mf1fnlycz4ws3yimzvsljaqmg5lqh-ruby3.3-bootsnap-1.18.3/lib/ruby/gems/3.3.0/gems/bootsnap-1.18.3/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:30:in `require'
/nix/store/fram1kw4iqnwli2dm0v29smcx266x7fb-ruby3.3-zeitwerk-2.6.13/lib/ruby/gems/3.3.0/gems/zeitwerk-2.6.13/lib/zeitwerk/kernel.rb:34:in `require'
/var/lib/zammad/config/pre_initializers/load_asset_gems.rb:10:in `block in <main>'
/var/lib/zammad/config/pre_initializers/load_asset_gems.rb:9:in `each'
/var/lib/zammad/config/pre_initializers/load_asset_gems.rb:9:in `<main>'
/nix/store/wx8mf1fnlycz4ws3yimzvsljaqmg5lqh-ruby3.3-bootsnap-1.18.3/lib/ruby/gems/3.3.0/gems/bootsnap-1.18.3/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:30:in `require'
/nix/store/fram1kw4iqnwli2dm0v29smcx266x7fb-ruby3.3-zeitwerk-2.6.13/lib/ruby/gems/3.3.0/gems/zeitwerk-2.6.13/lib/zeitwerk/kernel.rb:34:in `require'
/var/lib/zammad/config/application.rb:17:in `block in <main>'
/var/lib/zammad/config/application.rb:16:in `each'
/var/lib/zammad/config/application.rb:16:in `<main>'
/var/lib/zammad/Rakefile:7:in `require_relative'
/var/lib/zammad/Rakefile:7:in `<main>'
(See full trace by running task with --trace)
# Restoring PostgreSQL DB
# Clearing Cache ...
/nix/store/20959rvl1hp9xpg87p6h2v4l4xr340jj-ruby3.3-activesupport-7.0.8.1/lib/ruby/gems/3.3.0/gems/activesupport-7.0.8.1/lib/active_support/notifications/fanout.rb:3: warning: /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/mutex_m.rb was loaded from the standard library, but will no longer be part of the default gems starting from Ruby 3.4.0.
You can add mutex_m to your Gemfile or gemspec to silence this warning.
/nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69: warning: /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/drb.rb was loaded from the standard library, but will no longer be part of the default gems starting from Ruby 3.4.0.
You can add drb to your Gemfile or gemspec to silence this warning.
/nix/store/v89f0n91qqm2h330m9sz5rvcsn3d7phq-ruby3.3-execjs-2.9.1/lib/ruby/gems/3.3.0/gems/execjs-2.9.1/lib/execjs/runtimes.rb:68:in `autodetect': Could not find a JavaScript runtime. See https://github.com/rails/execjs for a list of available runtimes. (ExecJS::RuntimeUnavailable)
	from /nix/store/v89f0n91qqm2h330m9sz5rvcsn3d7phq-ruby3.3-execjs-2.9.1/lib/ruby/gems/3.3.0/gems/execjs-2.9.1/lib/execjs.rb:5:in `<module:ExecJS>'
	from /nix/store/v89f0n91qqm2h330m9sz5rvcsn3d7phq-ruby3.3-execjs-2.9.1/lib/ruby/gems/3.3.0/gems/execjs-2.9.1/lib/execjs.rb:4:in `<main>'
	from /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/wx8mf1fnlycz4ws3yimzvsljaqmg5lqh-ruby3.3-bootsnap-1.18.3/lib/ruby/gems/3.3.0/gems/bootsnap-1.18.3/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:30:in `require'
	from /nix/store/fram1kw4iqnwli2dm0v29smcx266x7fb-ruby3.3-zeitwerk-2.6.13/lib/ruby/gems/3.3.0/gems/zeitwerk-2.6.13/lib/zeitwerk/kernel.rb:34:in `require'
	from /var/lib/zammad/config/pre_initializers/load_asset_gems.rb:10:in `block in <main>'
	from /var/lib/zammad/config/pre_initializers/load_asset_gems.rb:9:in `each'
	from /var/lib/zammad/config/pre_initializers/load_asset_gems.rb:9:in `<main>'
	from /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/wx8mf1fnlycz4ws3yimzvsljaqmg5lqh-ruby3.3-bootsnap-1.18.3/lib/ruby/gems/3.3.0/gems/bootsnap-1.18.3/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:30:in `require'
	from /nix/store/fram1kw4iqnwli2dm0v29smcx266x7fb-ruby3.3-zeitwerk-2.6.13/lib/ruby/gems/3.3.0/gems/zeitwerk-2.6.13/lib/zeitwerk/kernel.rb:34:in `require'
	from /var/lib/zammad/config/application.rb:17:in `block in <main>'
	from /var/lib/zammad/config/application.rb:16:in `each'
	from /var/lib/zammad/config/application.rb:16:in `<main>'
	from /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/wx8mf1fnlycz4ws3yimzvsljaqmg5lqh-ruby3.3-bootsnap-1.18.3/lib/ruby/gems/3.3.0/gems/bootsnap-1.18.3/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:30:in `require'
	from /nix/store/ypgdqyq1w5wg59gi3gss6k29qkn5y2za-ruby3.3-railties-7.0.8.1/lib/ruby/gems/3.3.0/gems/railties-7.0.8.1/lib/rails/command/actions.rb:22:in `require_application!'
	from /nix/store/ypgdqyq1w5wg59gi3gss6k29qkn5y2za-ruby3.3-railties-7.0.8.1/lib/ruby/gems/3.3.0/gems/railties-7.0.8.1/lib/rails/command/actions.rb:14:in `require_application_and_environment!'
	from /nix/store/ypgdqyq1w5wg59gi3gss6k29qkn5y2za-ruby3.3-railties-7.0.8.1/lib/ruby/gems/3.3.0/gems/railties-7.0.8.1/lib/rails/commands/runner/runner_command.rb:33:in `perform'
	from /nix/store/czzpflwq3k6bcqq18h867qrn2c329lfm-ruby3.3-thor-1.3.1/lib/ruby/gems/3.3.0/gems/thor-1.3.1/lib/thor/command.rb:28:in `run'
	from /nix/store/czzpflwq3k6bcqq18h867qrn2c329lfm-ruby3.3-thor-1.3.1/lib/ruby/gems/3.3.0/gems/thor-1.3.1/lib/thor/invocation.rb:127:in `invoke_command'
	from /nix/store/czzpflwq3k6bcqq18h867qrn2c329lfm-ruby3.3-thor-1.3.1/lib/ruby/gems/3.3.0/gems/thor-1.3.1/lib/thor.rb:527:in `dispatch'
	from /nix/store/ypgdqyq1w5wg59gi3gss6k29qkn5y2za-ruby3.3-railties-7.0.8.1/lib/ruby/gems/3.3.0/gems/railties-7.0.8.1/lib/rails/command/base.rb:87:in `perform'
	from /nix/store/ypgdqyq1w5wg59gi3gss6k29qkn5y2za-ruby3.3-railties-7.0.8.1/lib/ruby/gems/3.3.0/gems/railties-7.0.8.1/lib/rails/command.rb:48:in `invoke'
	from /nix/store/ypgdqyq1w5wg59gi3gss6k29qkn5y2za-ruby3.3-railties-7.0.8.1/lib/ruby/gems/3.3.0/gems/railties-7.0.8.1/lib/rails/commands.rb:18:in `<main>'
	from /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
	from /nix/store/8pnhzc0630jbhs85c74983rfqq8cx3fv-ruby-3.3.7/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
	from /nix/store/wx8mf1fnlycz4ws3yimzvsljaqmg5lqh-ruby3.3-bootsnap-1.18.3/lib/ruby/gems/3.3.0/gems/bootsnap-1.18.3/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:30:in `require'
	from /var/lib/zammad/bin/rails:5:in `<main>'
# Starting Zammad
Failed to start zammad.service: Unit zammad.service not found.

# Zammad restored successfully - Sa 10. Mai 20:28:30 CEST 2025!

./zammad_restore.sh  5,99s user 2,02s system 50% cpu 15,980 total

```
Unfortunately, `zammad-web.service` wouldn’t start afterwards, complaining about being unable to change permissions in `tmp/cache/bootsnap/compile-cache-iseq/…`, until I `chown -R zammad:zammad /var/lib/zammad`. I wonder whether I should have run the restore script as the `zammad` user, not as root?

Anyway, afterwards, zammad came up successfully 🎉
