From: "Taverius" <Taverius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/vector: serviceConfig.LoadCredential support
Date: Thu, 30 Jan 2025 04:24:15 +0000
Message-ID: <377889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377889
X-GitHub-Login: Taverius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version
* Unstable (25.05)

### The Issue:
If you're using a secret manager like `sops-nix` that tries not to create secrets at build time, its currently kind of a pain to pass them to the vector service.

The user is dynamic, so it can't be referenced for secret_file ownership.

So you have to attach a static user to the service - not awesome, we use dynamic users for good reasons - or attach an extra additional group and give the secrets readability to that group, also not awesome.

Systemd provides a mechanism for this though, via `serviceConfig.LoadCredential`.

Given a tuple `local_file_name:/path/to/file`, it will read `/path/to/file` and make it available to the service with read permission at `${CREDENTIALS_DIRECTORY}/local_file_name`.

In the context of `services.vector`, you can pass a JSON file with an array of key:value pairs and reference them with a [secret.file](https://vector.dev/docs/reference/configuration/global-options/#secret.file) handler.

For reference, one can look at the [nixos/vmagent](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/monitoring/vmagent.nix) implementation.

It can't be done *quite* as elegantly for `vector` - there's no way to create a secret.file handler with a command-line option; the option would have to describe how the JSON array file becomes available as `${CREDENTIALS_DIRECTORY}/credentials.json` or something for use in the config file.

Then by appending - automatically when the option path is provided? I don't know how merging of objects works in nix, since there are secret stores like AWS too - to the config:
```nix
secret = {
  credentials = {
    type = "file";
    path = "${CREDENTIALS_DIRECTORY}/credentials.json";
  };
};
```
Enables access of the values with `SECRET[credentials.key]`.

Of course `vector` can provide multiple secret stores from different files and has another mechanism where the source is a directory, the filename the key and the file contents the value, but having just one is much better than having none or bypassing dynamic service users.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377889
