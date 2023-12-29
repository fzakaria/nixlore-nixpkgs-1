From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gitlab-rails console` fails with "Peer authentication failed for user "gitlab" (PG::ConnectionBad)"
Date: Fri, 29 Dec 2023 08:20:16 +0000
Message-ID: <277488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277488
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running `gitlab-rails console` gives the following error:

log
```
$ gitlab-rails console 
WARNING: The Rust extension for prometheus-client-mmap is unavailable, falling back to the legacy C extension.
  The Rust extension will be required in the next version. If you are compiling this gem from source,
  ensure your build system has a Rust compiler and clang: https://gitlab.com/gitlab-org/ruby/gems/prometheus-client-mmap
/nix/store/an58h65fd4x2isgfw9b8cxkvgh3kgrch-gitlab-env-16.5.3/lib/ruby/gems/3.0.0/gems/unleash-3.2.2/lib/unleash/strategy/util.rb:8: warning: already initialized constant Unleash::Strategy::Util::NORMALIZER
/nix/store/z76gl443z2p3y2snknz0qik2yprbd4rn-ruby3.0.6-unleash-3.2.2/lib/ruby/gems/3.0.0/gems/unleash-3.2.2/lib/unleash/strategy/util.rb:8: warning: previous definition of NORMALIZER was here

          ██     ██  █████  ██████  ███    ██ ██ ███    ██  ██████ 
          ██     ██ ██   ██ ██   ██ ████   ██ ██ ████   ██ ██      
          ██  █  ██ ███████ ██████  ██ ██  ██ ██ ██ ██  ██ ██   ███ 
          ██ ███ ██ ██   ██ ██   ██ ██  ██ ██ ██ ██  ██ ██ ██    ██ 
           ███ ███  ██   ██ ██   ██ ██   ████ ██ ██   ████  ██████  

******************************************************************************
  Your database has a single connection, and single connections were
  deprecated in GitLab 15.9 https://docs.gitlab.com/ee/update/deprecations.html#single-database-connection-is-deprecated.

  Please add a :ci section to your database, following these instructions:
  https://docs.gitlab.com/ee/install/installation.html#configure-gitlab-db-settings.
******************************************************************************

/nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/postgresql_adapter.rb:81:in `rescue in new_client': We could not find your database: gitlab. Which can be found in the database configuration file located at config/database.yml. (ActiveRecord::NoDatabaseError)

To resolve this issue:

- Did you create the database for this app, or delete it? You may need to create your database.
- Has the database name changed? Check your database.yml config has the correct database name.

To create your database, run:

        bin/rails db:create
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/postgresql_adapter.rb:77:in `new_client'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/postgresql_adapter.rb:37:in `postgresql_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:656:in `public_send'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:656:in `new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:700:in `checkout_new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:679:in `try_to_checkout_new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:640:in `acquire_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:341:in `checkout'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:181:in `connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_handler.rb:211:in `retrieve_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_handling.rb:313:in `retrieve_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_handling.rb:280:in `connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/model_schema.rb:407:in `table_exists?'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:95:in `get_primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:83:in `reset_primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:71:in `primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/delegation.rb:93:in `primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/finder_methods.rb:575:in `ordered_relation'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/finder_methods.rb:174:in `last'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/querying.rb:22:in `last'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/app/models/concerns/cacheable_attributes.rb:19:in `current_without_cache'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/app/models/concerns/cacheable_attributes.rb:63:in `rescue in current'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/app/models/concerns/cacheable_attributes.rb:51:in `current'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:60:in `uncached_application_settings'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:42:in `ensure_application_settings!'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:15:in `block in current_application_settings'
	from /nix/store/kq54awrdfvvvj9ligmhc918zkl5faipy-gemfile-and-lockfile/gems/gitlab-safe_request_store/lib/gitlab/safe_request_store/null_store.rb:37:in `fetch'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/forwardable.rb:238:in `fetch'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:15:in `current_application_settings'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:32:in `method_missing'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/initializers/8_devise.rb:165:in `block in <top (required)>'
	from /nix/store/m93b59sag9h66b1mg84kmq323v3z5h1v-ruby3.0.6-devise-4.8.1/lib/ruby/gems/3.0.0/gems/devise-4.8.1/lib/devise.rb:307:in `setup'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/initializers/8_devise.rb:7:in `<top (required)>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:667:in `load'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:667:in `block in load_config_initializer'
	from /nix/store/lcgkm9qswkvzbn4i5a4mcfa6274hz1sk-ruby3.0.6-activesupport-7.0.8/lib/ruby/gems/3.0.0/gems/activesupport-7.0.8/lib/active_support/notifications.rb:208:in `instrument'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:666:in `load_config_initializer'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:620:in `block (2 levels) in <class:Engine>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:619:in `each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:619:in `block in <class:Engine>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:32:in `instance_exec'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:32:in `run'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:61:in `block in run_initializers'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:228:in `block in tsort_each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:350:in `block (2 levels) in each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:422:in `block (2 levels) in each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:431:in `each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:421:in `block in each_strongly_connected_component_from'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:50:in `each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:50:in `tsort_each_child'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:415:in `call'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:415:in `each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:349:in `block in each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `call'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:226:in `tsort_each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:205:in `tsort_each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:60:in `run_initializers'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/application.rb:372:in `initialize!'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/environment.rb:7:in `<top (required)>'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/sx3w02x3kga4d5xyyam5qj8pryr8km8r-ruby3.0.6-zeitwerk-2.6.7/lib/ruby/gems/3.0.0/gems/zeitwerk-2.6.7/lib/zeitwerk/kernel.rb:38:in `require'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/application.rb:348:in `require_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/actions.rb:28:in `require_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/actions.rb:15:in `require_application_and_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/commands/console/console_command.rb:105:in `perform'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor/command.rb:27:in `run'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor/invocation.rb:127:in `invoke_command'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor.rb:392:in `dispatch'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/base.rb:87:in `perform'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command.rb:48:in `invoke'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/commands.rb:18:in `<top (required)>'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from bin/rails:4:in `<main>'
/nix/store/vkda7gf8s7g427ak2hga70axf64a0rqd-ruby3.0.6-pg-1.5.4/lib/ruby/gems/3.0.0/gems/pg-1.5.4/lib/pg/connection.rb:696:in `async_connect_or_reset': connection to server on socket "/run/postgresql/.s.PGSQL.5432" failed: FATAL:  Peer authentication failed for user "gitlab" (PG::ConnectionBad)
	from /nix/store/vkda7gf8s7g427ak2hga70axf64a0rqd-ruby3.0.6-pg-1.5.4/lib/ruby/gems/3.0.0/gems/pg-1.5.4/lib/pg/connection.rb:824:in `connect_to_hosts'
	from /nix/store/vkda7gf8s7g427ak2hga70axf64a0rqd-ruby3.0.6-pg-1.5.4/lib/ruby/gems/3.0.0/gems/pg-1.5.4/lib/pg/connection.rb:759:in `new'
	from /nix/store/vkda7gf8s7g427ak2hga70axf64a0rqd-ruby3.0.6-pg-1.5.4/lib/ruby/gems/3.0.0/gems/pg-1.5.4/lib/pg.rb:63:in `connect'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/postgresql_adapter.rb:78:in `new_client'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/postgresql_adapter.rb:37:in `postgresql_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:656:in `public_send'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:656:in `new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:700:in `checkout_new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:679:in `try_to_checkout_new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:640:in `acquire_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:341:in `checkout'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:181:in `connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_handler.rb:211:in `retrieve_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_handling.rb:313:in `retrieve_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_handling.rb:280:in `connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/model_schema.rb:407:in `table_exists?'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:95:in `get_primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:83:in `reset_primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:71:in `primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/delegation.rb:93:in `primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/finder_methods.rb:575:in `ordered_relation'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/finder_methods.rb:174:in `last'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/querying.rb:22:in `last'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/app/models/concerns/cacheable_attributes.rb:19:in `current_without_cache'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/app/models/concerns/cacheable_attributes.rb:63:in `rescue in current'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/app/models/concerns/cacheable_attributes.rb:51:in `current'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:60:in `uncached_application_settings'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:42:in `ensure_application_settings!'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:15:in `block in current_application_settings'
	from /nix/store/kq54awrdfvvvj9ligmhc918zkl5faipy-gemfile-and-lockfile/gems/gitlab-safe_request_store/lib/gitlab/safe_request_store/null_store.rb:37:in `fetch'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/forwardable.rb:238:in `fetch'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:15:in `current_application_settings'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:32:in `method_missing'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/initializers/8_devise.rb:165:in `block in <top (required)>'
	from /nix/store/m93b59sag9h66b1mg84kmq323v3z5h1v-ruby3.0.6-devise-4.8.1/lib/ruby/gems/3.0.0/gems/devise-4.8.1/lib/devise.rb:307:in `setup'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/initializers/8_devise.rb:7:in `<top (required)>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:667:in `load'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:667:in `block in load_config_initializer'
	from /nix/store/lcgkm9qswkvzbn4i5a4mcfa6274hz1sk-ruby3.0.6-activesupport-7.0.8/lib/ruby/gems/3.0.0/gems/activesupport-7.0.8/lib/active_support/notifications.rb:208:in `instrument'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:666:in `load_config_initializer'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:620:in `block (2 levels) in <class:Engine>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:619:in `each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:619:in `block in <class:Engine>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:32:in `instance_exec'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:32:in `run'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:61:in `block in run_initializers'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:228:in `block in tsort_each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:350:in `block (2 levels) in each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:422:in `block (2 levels) in each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:431:in `each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:421:in `block in each_strongly_connected_component_from'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:50:in `each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:50:in `tsort_each_child'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:415:in `call'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:415:in `each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:349:in `block in each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `call'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:226:in `tsort_each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:205:in `tsort_each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:60:in `run_initializers'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/application.rb:372:in `initialize!'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/environment.rb:7:in `<top (required)>'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/sx3w02x3kga4d5xyyam5qj8pryr8km8r-ruby3.0.6-zeitwerk-2.6.7/lib/ruby/gems/3.0.0/gems/zeitwerk-2.6.7/lib/zeitwerk/kernel.rb:38:in `require'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/application.rb:348:in `require_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/actions.rb:28:in `require_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/actions.rb:15:in `require_application_and_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/commands/console/console_command.rb:105:in `perform'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor/command.rb:27:in `run'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor/invocation.rb:127:in `invoke_command'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor.rb:392:in `dispatch'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/base.rb:87:in `perform'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command.rb:48:in `invoke'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/commands.rb:18:in `<top (required)>'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from bin/rails:4:in `<main>'
/nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/postgresql_adapter.rb:81:in `rescue in new_client': We could not find your database: gitlab. Which can be found in the database configuration file located at config/database.yml. (ActiveRecord::NoDatabaseError)

To resolve this issue:

- Did you create the database for this app, or delete it? You may need to create your database.
- Has the database name changed? Check your database.yml config has the correct database name.

To create your database, run:

        bin/rails db:create
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/postgresql_adapter.rb:77:in `new_client'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/postgresql_adapter.rb:37:in `postgresql_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:656:in `public_send'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:656:in `new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:700:in `checkout_new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:679:in `try_to_checkout_new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:640:in `acquire_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:341:in `checkout'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:181:in `connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_handler.rb:211:in `retrieve_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_handling.rb:313:in `retrieve_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_handling.rb:280:in `connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/model_schema.rb:407:in `table_exists?'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:95:in `get_primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:83:in `reset_primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:71:in `primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/delegation.rb:93:in `primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/finder_methods.rb:575:in `ordered_relation'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/finder_methods.rb:174:in `last'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/querying.rb:22:in `last'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/app/models/concerns/cacheable_attributes.rb:19:in `current_without_cache'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/app/models/concerns/cacheable_attributes.rb:55:in `current'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:60:in `uncached_application_settings'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:42:in `ensure_application_settings!'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:15:in `block in current_application_settings'
	from /nix/store/kq54awrdfvvvj9ligmhc918zkl5faipy-gemfile-and-lockfile/gems/gitlab-safe_request_store/lib/gitlab/safe_request_store/null_store.rb:37:in `fetch'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/forwardable.rb:238:in `fetch'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:15:in `current_application_settings'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:32:in `method_missing'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/initializers/8_devise.rb:165:in `block in <top (required)>'
	from /nix/store/m93b59sag9h66b1mg84kmq323v3z5h1v-ruby3.0.6-devise-4.8.1/lib/ruby/gems/3.0.0/gems/devise-4.8.1/lib/devise.rb:307:in `setup'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/initializers/8_devise.rb:7:in `<top (required)>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:667:in `load'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:667:in `block in load_config_initializer'
	from /nix/store/lcgkm9qswkvzbn4i5a4mcfa6274hz1sk-ruby3.0.6-activesupport-7.0.8/lib/ruby/gems/3.0.0/gems/activesupport-7.0.8/lib/active_support/notifications.rb:208:in `instrument'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:666:in `load_config_initializer'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:620:in `block (2 levels) in <class:Engine>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:619:in `each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:619:in `block in <class:Engine>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:32:in `instance_exec'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:32:in `run'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:61:in `block in run_initializers'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:228:in `block in tsort_each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:350:in `block (2 levels) in each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:422:in `block (2 levels) in each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:431:in `each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:421:in `block in each_strongly_connected_component_from'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:50:in `each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:50:in `tsort_each_child'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:415:in `call'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:415:in `each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:349:in `block in each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `call'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:226:in `tsort_each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:205:in `tsort_each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:60:in `run_initializers'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/application.rb:372:in `initialize!'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/environment.rb:7:in `<top (required)>'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/sx3w02x3kga4d5xyyam5qj8pryr8km8r-ruby3.0.6-zeitwerk-2.6.7/lib/ruby/gems/3.0.0/gems/zeitwerk-2.6.7/lib/zeitwerk/kernel.rb:38:in `require'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/application.rb:348:in `require_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/actions.rb:28:in `require_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/actions.rb:15:in `require_application_and_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/commands/console/console_command.rb:105:in `perform'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor/command.rb:27:in `run'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor/invocation.rb:127:in `invoke_command'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor.rb:392:in `dispatch'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/base.rb:87:in `perform'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command.rb:48:in `invoke'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/commands.rb:18:in `<top (required)>'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from bin/rails:4:in `<main>'
/nix/store/vkda7gf8s7g427ak2hga70axf64a0rqd-ruby3.0.6-pg-1.5.4/lib/ruby/gems/3.0.0/gems/pg-1.5.4/lib/pg/connection.rb:696:in `async_connect_or_reset': connection to server on socket "/run/postgresql/.s.PGSQL.5432" failed: FATAL:  Peer authentication failed for user "gitlab" (PG::ConnectionBad)
	from /nix/store/vkda7gf8s7g427ak2hga70axf64a0rqd-ruby3.0.6-pg-1.5.4/lib/ruby/gems/3.0.0/gems/pg-1.5.4/lib/pg/connection.rb:824:in `connect_to_hosts'
	from /nix/store/vkda7gf8s7g427ak2hga70axf64a0rqd-ruby3.0.6-pg-1.5.4/lib/ruby/gems/3.0.0/gems/pg-1.5.4/lib/pg/connection.rb:759:in `new'
	from /nix/store/vkda7gf8s7g427ak2hga70axf64a0rqd-ruby3.0.6-pg-1.5.4/lib/ruby/gems/3.0.0/gems/pg-1.5.4/lib/pg.rb:63:in `connect'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/postgresql_adapter.rb:78:in `new_client'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/postgresql_adapter.rb:37:in `postgresql_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:656:in `public_send'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:656:in `new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:700:in `checkout_new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:679:in `try_to_checkout_new_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:640:in `acquire_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:341:in `checkout'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_pool.rb:181:in `connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_adapters/abstract/connection_handler.rb:211:in `retrieve_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_handling.rb:313:in `retrieve_connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/connection_handling.rb:280:in `connection'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/model_schema.rb:407:in `table_exists?'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:95:in `get_primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:83:in `reset_primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/attribute_methods/primary_key.rb:71:in `primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/delegation.rb:93:in `primary_key'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/finder_methods.rb:575:in `ordered_relation'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/relation/finder_methods.rb:174:in `last'
	from /nix/store/bdfk653lhxq8c429civ7zkdgzwc34hc2-ruby3.0.6-activerecord-7.0.8/lib/ruby/gems/3.0.0/gems/activerecord-7.0.8/lib/active_record/querying.rb:22:in `last'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/app/models/concerns/cacheable_attributes.rb:19:in `current_without_cache'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/app/models/concerns/cacheable_attributes.rb:55:in `current'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:60:in `uncached_application_settings'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:42:in `ensure_application_settings!'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:15:in `block in current_application_settings'
	from /nix/store/kq54awrdfvvvj9ligmhc918zkl5faipy-gemfile-and-lockfile/gems/gitlab-safe_request_store/lib/gitlab/safe_request_store/null_store.rb:37:in `fetch'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/forwardable.rb:238:in `fetch'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:15:in `current_application_settings'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/lib/gitlab/current_settings.rb:32:in `method_missing'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/initializers/8_devise.rb:165:in `block in <top (required)>'
	from /nix/store/m93b59sag9h66b1mg84kmq323v3z5h1v-ruby3.0.6-devise-4.8.1/lib/ruby/gems/3.0.0/gems/devise-4.8.1/lib/devise.rb:307:in `setup'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/initializers/8_devise.rb:7:in `<top (required)>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:667:in `load'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:667:in `block in load_config_initializer'
	from /nix/store/lcgkm9qswkvzbn4i5a4mcfa6274hz1sk-ruby3.0.6-activesupport-7.0.8/lib/ruby/gems/3.0.0/gems/activesupport-7.0.8/lib/active_support/notifications.rb:208:in `instrument'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:666:in `load_config_initializer'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:620:in `block (2 levels) in <class:Engine>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:619:in `each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/engine.rb:619:in `block in <class:Engine>'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:32:in `instance_exec'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:32:in `run'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:61:in `block in run_initializers'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:228:in `block in tsort_each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:350:in `block (2 levels) in each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:422:in `block (2 levels) in each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:431:in `each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:421:in `block in each_strongly_connected_component_from'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:50:in `each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:50:in `tsort_each_child'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:415:in `call'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:415:in `each_strongly_connected_component_from'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:349:in `block in each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `call'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:347:in `each_strongly_connected_component'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:226:in `tsort_each'
	from /nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/tsort.rb:205:in `tsort_each'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/initializable.rb:60:in `run_initializers'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/application.rb:372:in `initialize!'
	from /nix/store/1pzddwhbwk4kk0l02ygd3kfa35j3rksf-gitlab-16.5.3/share/gitlab/config/environment.rb:7:in `<top (required)>'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/sx3w02x3kga4d5xyyam5qj8pryr8km8r-ruby3.0.6-zeitwerk-2.6.7/lib/ruby/gems/3.0.0/gems/zeitwerk-2.6.7/lib/zeitwerk/kernel.rb:38:in `require'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/application.rb:348:in `require_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/actions.rb:28:in `require_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/actions.rb:15:in `require_application_and_environment!'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/commands/console/console_command.rb:105:in `perform'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor/command.rb:27:in `run'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor/invocation.rb:127:in `invoke_command'
	from /nix/store/wfyrnyzfha58vmgarmqasr16qv7gaagn-ruby3.0.6-thor-1.2.2/lib/ruby/gems/3.0.0/gems/thor-1.2.2/lib/thor.rb:392:in `dispatch'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command/base.rb:87:in `perform'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/command.rb:48:in `invoke'
	from /nix/store/lwq894bayqpm94zajkmvkar6wdfxyi3c-ruby3.0.6-railties-7.0.8/lib/ruby/gems/3.0.0/gems/railties-7.0.8/lib/rails/commands.rb:18:in `<top (required)>'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/cjd5qzvddf8yi8r6d5scp1pny43ii7zk-ruby-3.0.6/lib/ruby/3.0.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from bin/rails:4:in `<main>'
```
### Steps To Reproduce

Add this to your `configuration.nix`:
```nix
services.gitlab = {
    enable = true;
    databasePasswordFile = "/etc/nixos/gitlab-postgres-pass.txt";
    initialRootPasswordFile = "/etc/nixos/gitlab-initial-root-pass.txt";
    secrets = {
      secretFile = "/etc/nixos/gitlab-secret.txt";
      otpFile = "/etc/nixos/gitlab-otp.txt";
      dbFile = "/etc/nixos/gitlab-db.txt";
      jwsFile = pkgs.runCommand "oidcKeyBase" {} "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
    };
  };
```
### Expected behavior

The console works.

### Additional context
Gitlab works fine on the web.

### Notify maintainers

@globin
@krav
@talyz
@yayayayaka
@yuka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.54, NixOS, 23.05 (Stoat), 23.05.5294.7790e078f897`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277488
