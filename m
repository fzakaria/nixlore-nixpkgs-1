From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Renaming error: option `services.forgejo.settings.DEFAULT.APP_NAME' does not exist.
Date: Sat, 04 Jan 2025 11:10:17 +0000
Message-ID: <370728.c2571256730@nixpkgs.nixlore.dev>
In-Reply-To: <370728@nixpkgs.nixlore.dev>
References: <370728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370728#issuecomment-2571256730
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand. That repo doesn't have any configuration at all for `services.forgejo`.
> 
> How is this impacting you? Directly eval'ing the option doesn't tell me why you're even seeing this error since you're not using it.

I'm trying to do some sanity checks on `config`, using [this code](https://gitlab.com/engmark/root/-/merge_requests/762/diffs):

```
let
  getServiceWarnings =
    serviceName: serviceOptions:
    let
      getOptionWarning =
        optionName: option:
        if
          (builtins.tryEval (
            option.isDefined or true
            && option ? default
            && (config.services.${serviceName}.${optionName} or null) != (option.default or null)
          )).value
        then
          "config.services.${serviceName}.enable = false && config.services.${serviceName}.${optionName} != options.services.${serviceName}.${optionName}.default"
        else
          null;
    in
    if (builtins.tryEval config.services.${serviceName}.enable or true).value then
      [ ]
    else
      lib.attrsets.mapAttrsToList getOptionWarning serviceOptions;

  unbrokenServices = lib.attrsets.removeAttrs options.services [
    "etebase-server" # https://github.com/NixOS/nixpkgs/issues/370726
    "forgejo" # https://github.com/NixOS/nixpkgs/issues/370728
    "gitlab-runner" # Renaming error: option `services.gitlab-runner.settings.check_interval' does not exist.
    "gotify" # Renaming error: option `services.gotify.environment.GOTIFY_SERVER_PORT' does not exist.
    "hedgedoc" # Renaming error: option `users.users.hedgedoc.extraGroups' does not exist.
    "hercules-ci-agent" # Renaming error: option `systemd.services.hercules-ci-agent.serviceConfig.User' does not exist.
    "keycloak" # Renaming error: option `services.keycloak.settings.hostname-strict-backchannel' does not exist.
    "mbpfan" # Renaming error: option `services.mbpfan.settings.general.max_fan1_speed' does not exist.
    "nagios" # error: cannot coerce null to a string: null
    "netbox" # error: attribute 'netbox_3_6' missing
    "pgbouncer" # Renaming error: option `services.pgbouncer.settings.pgbouncer.admin_users' does not exist.
    "redis" # Renaming error: option `services.redis.servers."".enable' does not exist.
    "unbound" # Renaming error: option `services.unbound.settings.server.interface' does not exist.
    "webdav-server-rs" # error: attribute 'webdav' missing
    "youtrack" # Renaming error: option `services.youtrack.environmentalParameters.base-url' does not exist.
  ];
in
{
  warnings = lib.lists.remove null (
    lib.lists.flatten (lib.attrsets.mapAttrsToList getServiceWarnings unbrokenServices)
  );
}
```

I have to exclude several services, including forgejo, for the code to run.

> When I worked around the impurity in your config, I didn't see the reported error at all.

What do you mean? Do you not get an "evaluation aborted" message when running `nix eval .#nixosConfigurations.ci.config.services.forgejo.appName` in the above repo?
