From: "liammcdermott" <liammcdermott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: `buildComposerProject2` does not work with Drupal projects
Date: Fri, 17 Jan 2025 16:40:48 +0000
Message-ID: <373626.c2598758010@nixpkgs.nixlore.dev>
In-Reply-To: <373626@nixpkgs.nixlore.dev>
References: <373626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373626#issuecomment-2598758010
X-GitHub-Login: liammcdermott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coffeeispower yeah, that's exactly it.

Just to add more context, in case it helps, there is an official Composer plugin ([composer/installers](https://github.com/composer/installers)), which allows installing dependencies in directories other than `vendor`. Projects that implement it specify an `extra.installer-paths` key in their `composer.json`.

Both Drupal and Wordpress use it, so that's most PHP sites on the Internet (though I'm not sure how many people use WP with Composer, tbf).

This is Drupal's `installer-paths`:

```composer.json
  "extra": {
    "installer-paths": {
      "web/core": [
        "type:drupal-core"
      ],
      "web/libraries/ckeditor/plugins/{$name}": [
        "vendor:ckeditor-plugin"
      ],
      "web/libraries/{$name}": [
        "type:drupal-library"
      ],
      "web/modules/contrib/{$name}": [
        "type:drupal-module"
      ],
      "web/profiles/contrib/{$name}": [
        "type:drupal-profile"
      ],
      "web/themes/contrib/{$name}": [
        "type:drupal-theme"
      ],
      "drush/Commands/contrib/{$name}": [
        "type:drupal-drush"
      ],
      "web/modules/custom/{$name}": [
        "type:drupal-custom-module"
      ],
      "web/profiles/custom/{$name}": [
        "type:drupal-custom-profile"
      ],
      "web/themes/custom/{$name}": [
        "type:drupal-custom-theme"
      ],
      "web/private/scripts/quicksilver/{$name}/": [
        "type:quicksilver-script"
      ]
    },
```

Here's [a link to `installer-paths` in the composer.json](https://github.com/roots/bedrock/blob/master/composer.json#L60) of a popular Composer implementation for Wordpress (Composer implementations in WP seems a bit fractured).
