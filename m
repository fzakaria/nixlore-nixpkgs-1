From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bip: 0.8.9 -> 0.9.3
Date: Fri, 01 Dec 2023 06:09:20 +0000
Message-ID: <271248.c1835523882@nixpkgs.nixlore.dev>
In-Reply-To: <271248@nixpkgs.nixlore.dev>
References: <271248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271248#issuecomment-1835523882
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy are you testing its functionality? I've written a patch but don't know if it fully works.
> 
> ```diff
> diff --git a/src/connection.c b/src/connection.c
> index 0a138eb..70d7d3a 100644
> --- a/src/connection.c
> +++ b/src/connection.c
> @@ -1171,32 +1171,37 @@ static connection_t *connection_init(int anti_flood, int ssl, time_t timeout,
>  static int ctx_set_dh(SSL_CTX *ctx)
>  {
>  	/* Return ephemeral DH parameters. */
> -	DH *dh = NULL;
> -	FILE *f;
> +	EVP_PKEY* dh;
> +	BIO *f;
>  	long ret;
> +	unsigned long error;
>  
> -	if ((f = fopen(conf_client_dh_file, "r")) == NULL) {
> +	if ((f = BIO_new_file(conf_client_dh_file, "r")) == NULL) {
>  		mylog(LOG_ERROR, "Unable to open DH parameters (%s): %s",
>  		      conf_client_dh_file, strerror(errno));
>  		return 0;
>  	}
>  
> -	dh = PEM_read_DHparams(f, NULL, NULL, NULL);
> -	fclose(f);
> -
> -	if (dh == NULL) {
> -		mylog(LOG_ERROR, "Could not parse DH parameters from: %s",
> -		      conf_client_dh_file);
> -		return 0;
> +	if (f) {
> +		dh = EVP_PKEY_new();
> +		if (!PEM_read_bio_Parameters(f, &dh)) {
> +			BIO_free(f);
> +			while ((error = ERR_get_error()))
> +        mylog(LOG_ERROR, "SSL: %s", ERR_error_string(error, NULL));
> +			mylog(LOG_ERROR, "Could not parse DH parameters from: %s",
> +				  conf_client_dh_file);
> +      return 0;
> +		}
> +		BIO_free(f);
>  	}
>  
>  // SSL crap: passing argument 3 of ‘SSL_CTX_ctrl’ with different width due to
>  // prototype
>  #pragma GCC diagnostic push
>  #pragma GCC diagnostic ignored "-Wtraditional-conversion"
> -	ret = SSL_CTX_set_tmp_dh(ctx, dh);
> +	ret = SSL_CTX_set0_tmp_dh_pkey(ctx, dh);
>  #pragma GCC diagnostic pop
> -	DH_free(dh);
> +	EVP_PKEY_free(dh);
>  
>  	if (ret != 1) {
>  		mylog(LOG_ERROR, "Unable to set DH parameters: %s",
> ```

sorry, I know almost nothing of bip. All I know its builds and runs ( executes :-) 

my interest is in removing openssl 1.1, but happy to test/help is anyway I can
