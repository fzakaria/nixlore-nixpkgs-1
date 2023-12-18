From: "gunar" <gunar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Mon, 18 Dec 2023 18:52:17 +0000
Message-ID: <273509.c1861330032@nixpkgs.nixlore.dev>
In-Reply-To: <273509@nixpkgs.nixlore.dev>
References: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509#issuecomment-1861330032
X-GitHub-Login: gunar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've written a small script to generate code to put under `policies.ExtensionSettings`

Click to expand
```sh
#!/bin/sh
set -e 
name="$1"

if [ -z "$name" ]; then
    echo "Usage: $0 <extension-name>"
    exit 1
fi

ADDON_NAME=$1
TEMP_DIR=$(mktemp -d)

# Define a cleanup function
cleanup() {
  echo "Cleaning up $ADDON_NAME"
    rm -rf "$TEMP_DIR"
}

# Set the trap to call cleanup function on EXIT signal
trap cleanup EXIT

echo "Installing $ADDON_NAME"

# Main script logic
cd "$TEMP_DIR" || exit
url="https://addons.mozilla.org/firefox/downloads/latest/${ADDON_NAME}/addon-902866-latest.xpi"
curl -L --silent -o "${ADDON_NAME}.xpi" "$url" 2>&1 >/dev/null
unzip "${ADDON_NAME}.xpi" >/dev/null
id=$(jq -r ".browser_specific_settings.gecko.id"<manifest.json)
if [ -z "$id" ] || [ "$id" = "null" ]; then
  id=$(jq -r ".applications.gecko.id"<manifest.json)
  if [ -z "$id" ] || [ "$id" = "null" ]; then
    id=$(jq -r ".addon_id" <mozilla-recommendation.json)
    if [ -z "$id" ] || [ "$id" = "null" ]; then
      echo "Could not find id in manifest.json"
      exit 1
    fi
  fi
fi
cd - || exit
printf "
          \"${id}\" = {
            install_url = \"${url}\";
            installation_mode = \"force_installed\";
          };"
```
Do note that migrating from `nixExtensions` to policies effectively re-installed all extensions, which meant losing all extension configurations.
